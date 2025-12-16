import torch
import clip
from PIL import Image
from pillow_heif import register_heif_opener
import os
from dotenv import load_dotenv, dotenv_values
import heapq
import sys
import logging
from concurrent.futures import ThreadPoolExecutor

load_dotenv() 

#https://stackoverflow.com/questions/54395735/how-to-work-with-heic-image-file-types-in-python#69988418
register_heif_opener() # required to deal with HEIC apple files

#https://docs.python.org/3/howto/logging.html
logging.getLogger("PIL").setLevel(logging.WARNING)
logger = logging.getLogger(__name__)
logging.basicConfig(format='%(asctime)s - %(levelname)s - %(message)s',filename='image_classification.log', encoding='utf-8', level=logging.DEBUG, filemode='w')
#Remove filemode='w' if you want the log file to append rather than overwrite each time the program is run


### SETTING UP GPU USAGE ON MAC ###
#https://developer.apple.com/metal/pytorch/
device = "cpu"
if torch.backends.mps.is_available():
    device = torch.device("mps")
elif torch.cuda.is_available():
    device = torch.device("cuda")
print(f"Device: {device}")

### LOAD MODEL ###
model, preprocess = clip.load("ViT-B/32", device=device)
print("Model loaded successfully")

def transform_class_name(folder_name):
    return folder_name.replace("_", " ").lower()

def load_images(img_path):
    try:
        with Image.open(img_path) as img:
            image = preprocess(img.convert("RGB"))
            return image 
    except Exception:
        logger.warning(f"Skipping unreadable image: {img_path}")
        return None 


def add_image_embeddings(dataset_dir):
    image_embeddings = {}
    
    for fol_name in os.listdir(dataset_dir):
        folder_path = os.path.join(dataset_dir, fol_name)
        if not os.path.isdir(folder_path):
            continue

        img_paths = [os.path.join(folder_path, file) for file in os.listdir(folder_path)]

        ### Multi-threading Image Loading and Preprocessing ###
        with ThreadPoolExecutor(max_workers=8) as executor:
            preprocessed_images = list(executor.map(load_images, img_paths))
        preprocessed_images = [img for img in preprocessed_images if img is not None]
        if not preprocessed_images:
            logger.warning(f"No valid images found in folder {folder_path}")

        try:
            ### GPU BATCHING ###
            batch = torch.cat([img.unsqueeze(0) for img in preprocessed_images], dim=0).to(device)  
            with torch.no_grad():
                image_feature_embeddings = model.encode_image(batch)

                if image_feature_embeddings.ndim != 2:
                    logger.warning(f"Unexpected embedding shape {image_feature_embeddings.shape} for folder path {folder_path}")

                norm = image_feature_embeddings.norm(dim=-1, keepdim=True)
                zero_mask = norm.squeeze(-1) == 0
                if zero_mask.any():
                    for i, zero in enumerate(zero_mask):
                        if zero:
                            logger.warning("Zero normalisation value encountered in image embeddings of dataset - embedding skipped - folder path: {folder_path}")
                            #raise ValueError("Zero Norm value encountered in image embedding")
    
                    image_feature_embeddings = image_feature_embeddings[~zero_mask] # Filter out zero-norms
                    if image_feature_embeddings.shape[0] == 0:
                        logger.warning(f"All embeddings are zero-norm, the entire folder {folder_path} has been skipped")
                        continue
                    norm = image_feature_embeddings.norm(dim=-1, keepdim=True)
                image_feature_embeddings /= norm 
                #image_feature_embeddings = image_feature_embeddings.cpu() # move to cpu
            class_name = transform_class_name(fol_name)
            image_embeddings[class_name] = image_feature_embeddings
        except Exception:
            logger.exception(f"Failed to encode image - folder path: {folder_path}")
            continue
        logger.info(f"FINISHED embedding dataset.")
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
            norm = text_features.norm(dim=-1, keepdim=True)
            if torch.any(norm == 0):
                raise ValueError("Zero Norm value encountered in image embedding")
            text_features /= norm
            text_embeddings[class_name] = text_features.cpu()
    return text_embeddings

def setup():
    dataset_dir = os.getenv("DATASET_DIRECTORY")
    if os.path.exists(dataset_dir) == False:
        logger.error(f"Dataset Directory does not exist: {dataset_dir}")
        raise FileNotFoundError("Dataset Directory does not exist")
    if not isinstance(dataset_dir, str):
        logger.error(f"Dataset Directory is not a string: {dataset_dir}")
        raise TypeError("Dataset Directory is the incorrect datatype")
    #text_embeddings = add_text_embeddings(dataset_dir)  # CURRENTLY NOT USED
    # Maybe in future combine text embeddings with image embeddings, using weights E.g. alpha 0.7 0.7* img + 0.3 * text
    image_embeddings = add_image_embeddings(dataset_dir)
    if image_embeddings is not None:
        return image_embeddings
    return None

def identify_artefact(artefact_img_path, image_embeddings ):
    ### INPUT VALIDATION ####
    if not isinstance(artefact_img_path, str):
        logger.error("artefact_img_path is not a string filepath")
        return None ,False
        #raise TypeError("img_input_path must be a file path")
    if not image_embeddings or not isinstance(image_embeddings, dict):
        logger.error("Image embeddings must be a non-empty dictionary")
        return None, False
        #raise ValueError("image_embeddings must be a non-empty dictionary")
    if os.path.exists(artefact_img_path) == False:
        logger.error("Input Image path does not exist: %s", artefact_img_path)
        return None, False
        #raise FileNotFoundError("input image path does not exist")

    try:
        with Image.open(artefact_img_path) as img:
            artefact_image = preprocess(img.convert("RGB")).unsqueeze(0).to(device)
        with torch.no_grad():
            artefact_image_features = model.encode_image(artefact_image)

            norm = artefact_image_features.norm(dim=-1, keepdim=True)
            if torch.any(norm == 0):
                logger.error("Zero normalisation value encountered in image embedding")
                return None, False
                #raise ValueError("Zero Norm value encountered in image embedding")
            artefact_image_features /= norm
    except Exception as e:
        logger.exception("Failed to process artefact image")
        return None, False

    ### COSINE SIMILARITY ###
    cosine_sim_dict = {}

    for class_name, class_img_features in image_embeddings.items():
        if not torch.is_tensor(class_img_features):
            #raise TypeError("class_img_feature must be a tensor")
            logger.error(f"class_img_features must be a tensor - {class_img_features}")
            # Skip this class
            continue

        if class_img_features.ndim != 2:
            logger.error(f"Class_img_embeddings of {class_name} have invalid tensor shape")
            # Skip this class
            continue
        if class_img_features.shape[0] == 0:
            cosine_sim_dict[class_name] = 0.0
            # Skip this class
            continue
        if class_img_features.shape[1] != artefact_image_features.shape[1]:
            logger.error("Embedding Dimension Mismatch: {class_img_features} vs {artefact_image_features}")
            # Skip this class
            continue

        class_img_features = image_embeddings[class_name].to(device)

        similarities = class_img_features @ artefact_image_features.T
        if torch.isnan(similarities).any():
            image_cosine = 0.0
        else:
            image_cosine = similarities.max().item()
            # Cosine similarity - Max value - Tensor converted into number, and if empty, default to 0.0

        cosine_sim_dict[class_name] = image_cosine
        if not cosine_sim_dict:
            logger.error("No valid class embeddings found")
            return None, False

    #https://www.geeksforgeeks.org/python/python-program-to-find-n-largest-elements-from-a-list/
    k = min(3, len(cosine_sim_dict))
    top_k = heapq.nlargest(k, cosine_sim_dict.items(), key = lambda x: x[1]) # Top 3 highest confidence scores
    logger.info(f"Top {k} Predictions: {top_k}")
    return top_k, True # Array of tuples

def main():
    img_input_path = sys.argv[1]  
    if len(sys.argv) != 2:
        # Run one at a time
        print("ERROR: Invalid No. of Arguments")
        print("EXAMPLE USAGE: python3 model.py ABCD123.jpg")
    if (len(img_input_path) == 0 or os.path.exists(img_input_path) == False):
        logger.error(f"Invalid input image path - {img_input_path}")
        raise FileNotFoundError("Invalid Input Image Path")

    image_embeddings = setup()
    if image_embeddings is None:
        logger.error("setup() returned none - image embeddings is none")
        raise ValueError("Image Embeddings of Dataset Directory is none")

    top_k, result = identify_artefact(img_input_path, image_embeddings=image_embeddings)
    if top_k is not None and result != False:
        logger.info("Successfully found similiarities: {top_k}")
        return top_k, result


if __name__ == "__main__":
    main()
    print("Finished running model")



