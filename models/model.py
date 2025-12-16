import torch
import clip
from PIL import Image
from pillow_heif import register_heif_opener
import os
from dotenv import load_dotenv, dotenv_values

load_dotenv()
register_heif_opener()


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

def add_image_embeddings(fol_names, dataset_dir):
    image_embeddings = {}
    count_misses = 0
    for i, fol_name in enumerate(os.listdir(dataset_dir)):
        folder_path = os.path.join(dataset_dir, fol_name)
        if not os.path.isdir(folder_path):
            count_misses+=1
            continue
        class_img_embeddings = []
        for file in os.listdir(folder_path):
            img_path = os.path.join(folder_path, file)
            print(f"Image Path: {img_path}")
            try:
                image = preprocess(Image.open(img_path)).unsqueeze(0).to(device)
                with torch.no_grad():
                    image_features = model.encode_image(image)
                    image_features /= image_features.norm(dim=-1, keepdim=True)
                class_img_embeddings.append(image_features.cpu())
            except Exception as e:
                print(f"ERROR: {e}\nFailed to process {img_path}\n")
        if (len(class_img_embeddings) > 0):
            print(f"Image feature: {class_img_embeddings}")
            image_embeddings[fol_names[i - count_misses]] = torch.cat(class_img_embeddings, dim=0)
        return image_embeddings

def get_full_class_names(dataset_dir):
    fol_names = []
    ### Iterate through file directory ###
    for fol_name in os.listdir(dataset_dir):
        folder_path = os.path.join(dataset_dir, fol_name)
        if os.path.isdir(folder_path):
            fol_name = fol_name.lower().split("_")
            if fol_name[0] != 'unknown': # Remove those Unknown Egyptian folders
                fol_names.append(" ".join(fol_name)) # Folder names into one string
    return fol_names

### TEXT ###
def add_text_embeddings(fol_names):
    text_embeddings = {}
    # https://muneebdev.com/openai-clip-implementation-code-tutorial/?utm_source=chatgpt.com
    for class_name in fol_names:
        text_tokens = clip.tokenize([class_name]).to(device)
        with torch.no_grad():
            text_features = model.encode_text(text_tokens)
            text_features /= text_features.norm(dim=-1, keepdim=True) # Normalisation
            text_embeddings[class_name] = text_features.cpu()
    return text_embeddings

def training():
    dataset_dir = os.getenv("DATASET_DIRECTORY")
    fol_names = get_full_class_names(dataset_dir)
    text_embeddings = add_text_embeddings(fol_names)
    image_embeddings = add_image_embeddings(fol_names, dataset_dir)
    print('='*80)
    print(f"Text Embeddings:\n{text_embeddings}")
    print('='*80)
    print("\n")
    print('='*80)
    print(f"Image Embeddings\n{image_embeddings}")
    print('='*80)

def main():
    training()

if __name__ == "__main__":
    main()

"""
Using the folder name as the key, create text embeddings for each folder, and image embeddings 
using the images inside the folder
"""


