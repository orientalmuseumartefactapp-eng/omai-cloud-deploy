import heapq
import os
import sys
import time
from concurrent.futures import ThreadPoolExecutor
import logging

import clip
import cv2
import torch
from dotenv import dotenv_values, load_dotenv
from PIL import Image
from pillow_heif import register_heif_opener

load_dotenv() 

#https://stackoverflow.com/questions/54395735/how-to-work-with-heic-image-file-types-in-python#69988418
register_heif_opener() # required to deal with HEIC apple files

#https://docs.python.org/3/howto/logging.html
logger = logging.getLogger(__name__)
logging.getLogger("PIL").setLevel(logging.WARNING)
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
start = time.time()
model, preprocess = clip.load("ViT-B/32", device=device)
end = time.time()
print("Model loaded successfully")
print(f"Time taken to load model: {end - start}")

total_gpu_batching_time = 0.0
total_img_embed_time = 0.0

def load_images(img_path):
    extension = os.path.splitext(img_path)[1].lower()

    ### HEIC fallback measure ###
    if extension == ".heic":
        try:
            with Image.open(img_path) as img:
                image = preprocess(img.convert("RGB"))
                return image 
        except Exception:
            logger.warning(f"Skipping unreadable image: {img_path}")

    ### OPENCV FOR ALL OTHER IMAGE TYPES ### 
    cv_img = cv2.imread(img_path, cv2.IMREAD_COLOR)
    if cv_img is None:
        logger.warning(f"Skipping unreadable image: {img_path}")
        return None

    img_rgb = cv2.cvtColor(cv_img, cv2.COLOR_BGR2RGB) #Converting from BGR to RGB

    ### Model expects Pillow format for preprocess ###
    ### Convert OpenCV into Pillow format ###
    img_pil = Image.fromarray(img_rgb)
    image = preprocess(img_pil) 

    return image


def cosine_similarity(image_embeddings, artefact_image_features):
    ### COSINE SIMILARITY ###
    cosine_sim_dict = {}

    start = time.time()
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

        try:

            # Cosine Similarity
            similarities = class_img_features @ artefact_image_features.T
            
            if torch.isnan(similarities).any():
                image_cosine = 0.0
            else:
                image_cosine = similarities.max().item()
            # Cosine similarity - Max value - Tensor converted into number, and if empty, default to 0.0
            cosine_sim_dict[class_name] = image_cosine
        except Exception:
            logger.exception(f"Failed cosine similarity calculation for class {class_name}")

        if not cosine_sim_dict:
            logger.error("No valid class embeddings found")
            return None, False
    end = time.time()
    print(f"Time taken for Cosine Similarity Computation: {end - start}")
    return cosine_sim_dict, True




def top_k_confidence(cosine_sim_dict, k):
    #https://www.geeksforgeeks.org/python/python-program-to-find-n-largest-elements-from-a-list/
    start = time.time()
    k = min(k, len(cosine_sim_dict))
    top_k = heapq.nlargest(k, cosine_sim_dict.items(), key = lambda x: x[1]) # Top 3 highest confidence scores
    end = time.time()
    print(f"Time taken to find {k} predictions: {end - start}")
    logger.info(f"Top {k} Predictions: {top_k}")
    return top_k, True # Array of tuples

def identify_artefact(artefact_img_path, image_embeddings, top_k_no ):
    ### INPUT VALIDATION ####
    if not isinstance(artefact_img_path, str):
        logger.error("artefact_img_path is not a string filepath")
        return None ,False
        #raise TypeError("img_input_path must be a file path")
    if not image_embeddings or not isinstance(image_embeddings, dict):
        logger.error("Image embeddings must be a non-empty dictionary")
        return None, False
        #raise ValueError("image_embeddings must be a non-empty dictionary")
    if not os.path.exists(artefact_img_path):
        logger.error("Input Image path does not exist: %s", artefact_img_path)
        return None, False
        #raise FileNotFoundError("input image path does not exist")

    try:
        artefact_image = load_images(artefact_img_path).unsqueeze(0).to(device)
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

    cosine_sim_dict, result = cosine_similarity(image_embeddings, artefact_image_features)
    if cosine_sim_dict is None or not result:
        logger.warning("cosine_sim_dict is None or cosine_similarity returned False")
        return None, False
    top_k, result = top_k_confidence(cosine_sim_dict, top_k_no)
    return top_k, result


     

    

def main():
    img_input_path = sys.argv[1]  
    if len(sys.argv) != 2:
        # Run one at a time
        print("ERROR: Invalid No. of Arguments")
        print("EXAMPLE USAGE: python3 model.py ABCD123.jpg")
    if (len(img_input_path) == 0 or not os.path.exists(img_input_path)):
        logger.error(f"Invalid input image path - {img_input_path}")
        raise FileNotFoundError("Invalid Input Image Path")

    image_embeddings = setup()
    if image_embeddings is None:
        logger.error("setup() returned none - image embeddings is none")
        raise ValueError("Image Embeddings of Dataset Directory is none")

    top_k, result = identify_artefact(img_input_path, image_embeddings, 3)
    if top_k is not None and result:
        logger.info(f"Successfully found similarities: {top_k}")
        print(f"Time taken for GPU Batching and Normalisation: {total_gpu_batching_time}")
        print(f"Time taken for Image Embeddings: {total_img_embed_time}")
        print(f"Successfully found similarities: {top_k}")
        return top_k, result


if __name__ == "__main__":
    main()
    print("Finished running model")



