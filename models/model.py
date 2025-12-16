import torch
import clip
from PIL import Image
from pillow_heif import register_heif_opener
import os
from dotenv import load_dotenv, dotenv_values
import heapq
import sys

load_dotenv() 

#https://stackoverflow.com/questions/54395735/how-to-work-with-heic-image-file-types-in-python#69988418
register_heif_opener() # required to deal with HEIC apple files



### SETTING UP GPU USAGE ON MAC ###
#https://developer.apple.com/metal/pytorch/
device = "cpu"
if torch.backends.mps.is_available():
    device = torch.device("mps")
elif torch.cuda.is_available():
    device = torch.device("cuda")
print(f"Device: {device}\n")

### LOAD MODEL ###
model, preprocess = clip.load("ViT-B/32", device=device)
print("Model loaded successfully")

def transform_class_name(folder_name):
    return folder_name.replace("_", " ").lower()

def add_image_embeddings(dataset_dir):
    image_embeddings = {}
    for fol_name in os.listdir(dataset_dir):
        folder_path = os.path.join(dataset_dir, fol_name)
        if not os.path.isdir(folder_path):
            continue

        class_img_embeddings = []

        for file in os.listdir(folder_path):
            img_path = os.path.join(folder_path, file)
            try:
                image = preprocess(Image.open(img_path)).unsqueeze(0).to(device)
                with torch.no_grad():
                    image_features = model.encode_image(image)
                    image_features /= image_features.norm(dim=-1, keepdim=True)
                class_img_embeddings.append(image_features.cpu())
            except Exception as e:
                print(f"ERROR: {e}\nFailed to process {img_path}\n")
        if (len(class_img_embeddings) > 0):
            class_name = transform_class_name(fol_name)
            image_embeddings[class_name] = torch.cat(class_img_embeddings, dim=0)
        else:
            print(f"ERROR: No valid images in {fol_name}")
    return image_embeddings

### TEXT ###
def add_text_embeddings(dataset_dir):
    text_embeddings = {}
    fol_names = []
    for fol_name in os.listdir(dataset_dir):
        folder_path = os.path.join(dataset_dir, fol_name)
        if not os.path.isdir(folder_path):
            continue
        fol_names.append(transform_class_name(fol_name))
    # https://muneebdev.com/openai-clip-implementation-code-tutorial/?utm_source=chatgpt.com
    for class_name in fol_names:
        text_tokens = clip.tokenize([class_name]).to(device)
        with torch.no_grad():
            text_features = model.encode_text(text_tokens)
            text_features /= text_features.norm(dim=-1, keepdim=True) # Normalisation
            text_embeddings[class_name] = text_features.cpu()
    return text_embeddings

def setup():
    dataset_dir = os.getenv("DATASET_DIRECTORY")
    #text_embeddings = add_text_embeddings(dataset_dir)  # CURRENTLY NOT USED
    image_embeddings = add_image_embeddings(dataset_dir)
    return image_embeddings

def identify_artefact(artefact_img_path, image_embeddings ):
    try:
        artefact_image = preprocess(Image.open(artefact_img_path)).unsqueeze(0).to(device)
        with torch.no_grad():
            artefact_image_features = model.encode_image(artefact_image)
            artefact_image_features /= artefact_image_features.norm(dim=-1, keepdim=True)
    except Exception as e:
        print(f"ERROR: {e}\n")
        return None

    cosine_sim_dict = {}

    for class_name, class_img_features in image_embeddings.items():
        class_img_features = image_embeddings[class_name].to(device)

        if class_img_features.shape[0] > 0:
            image_cosine = (class_img_features @ artefact_image_features.T).max().item()  
            # Cosine similarity - Max value - Tensor converted into number, and if empty, default to 0.0
        else:
            image_cosine = 0.0

        cosine_sim_dict[class_name] = image_cosine

    #https://www.geeksforgeeks.org/python/python-program-to-find-n-largest-elements-from-a-list/
    top_3 = heapq.nlargest(3, cosine_sim_dict.items(), key = lambda x: x[1]) # Top 3 highest confidence scores
    print(f"Top 3 Predictions for Artefact: {top_3}")
    return top_3 # Array of tuples

def main():
    img_input_path = sys.argv[1]  
    if (len(img_input_path) == 0 or os.path.exists(img_input_path) == False):
        print(f"ERROR: Invalid Input Image Path")
        return
    image_embeddings = setup()
    identify_artefact(img_input_path, image_embeddings=image_embeddings)

if __name__ == "__main__":
    main()



