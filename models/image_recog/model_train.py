import os
import time
from concurrent.futures import ThreadPoolExecutor
import logging

import clip
import cv2
import torch
from dotenv import load_dotenv
from PIL import Image
from pillow_heif import register_heif_opener

"""
Purpose: Extract Image Embeddings from dataset and save them in a file called image_embeddings.pt
"""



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

def save_embeddings_to_file(image_embeddings, cache_path="image_embeddings.pt"):
    try:
        torch.save(image_embeddings, cache_path)
        logger.info(f"Image Dataset Embeddings cached to {cache_path}")
    except Exception:
        logger.exception("Failed to cache embeddings")
    return None

def load_embeddings(cache_path="image_embeddings.pt"):
    if os.path.exists(cache_path):
        try:
            start = time.time()
            image_embeddings = torch.load(cache_path, map_location="cpu")
            ### Moving from CPU to GPU ###
            image_embeddings = {key: val.to(device) for key, val in image_embeddings.items()}
            logger.info(f"Loaded cached image embeddings from {cache_path}")
            end = time.time()
            global total_img_embed_time
            total_img_embed_time += (end - start)
            return image_embeddings
        except Exception:
            logger.exception("Failed to load cached embeddings")
            return None
    return None


def transform_class_name(folder_name):
    return folder_name.replace("_", " ").lower()

def load_images(img_path):
    ### Load each image splitting between HEIC or other image type for preprocessing ###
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


def add_image_embeddings(dataset_dir):
    ### Add each image file to dictionary called image_embeddings ###
    image_embeddings = {}
    
    for fol_name in os.listdir(dataset_dir):
        folder_path = os.path.join(dataset_dir, fol_name)
        if not os.path.isdir(folder_path):
            continue

        img_paths = [os.path.join(folder_path, file) for file in os.listdir(folder_path)]

        start = time.time()
        ### Multi-threading Image Loading and Preprocessing ###
        with ThreadPoolExecutor(max_workers=os.cpu_count()) as executor:
            preprocessed_images = list(executor.map(load_images, img_paths))
        preprocessed_images = [img for img in preprocessed_images if img is not None]
        if not preprocessed_images:
            logger.warning(f"No valid images found in folder {folder_path}")
            continue
        end = time.time()
        change = end - start
        global total_img_embed_time
        total_img_embed_time += change

        try:
            start = time.time()
            ### GPU BATCHING ###
            batch = torch.stack(preprocessed_images)
            batch = batch.to(device) # Move to GPU

            with torch.no_grad():

                ### Normalisation of each image ###
                image_feature_embeddings = model.encode_image(batch)

                if image_feature_embeddings.ndim != 2:
                    logger.warning(f"Unexpected embedding shape {image_feature_embeddings.shape} for folder path {folder_path}")

                norm = image_feature_embeddings.norm(dim=-1, keepdim=True)
                zero_mask = norm.squeeze(-1) == 0

                # Check for any zero norms and filter them out of the embeddings
                if zero_mask.any():
                    for i, zero in enumerate(zero_mask):
                        if zero:
                            logger.warning(f"Zero normalisation value encountered in image embeddings of dataset - embedding skipped - folder path: {folder_path}")
                            #raise ValueError("Zero Norm value encountered in image embedding")
    
                    image_feature_embeddings = image_feature_embeddings[~zero_mask] # Filter out zero-norms

                    if image_feature_embeddings.shape[0] == 0:
                        logger.warning(f"All embeddings are zero-norm, the entire folder {folder_path} has been skipped")
                        continue
                    
                    norm = image_feature_embeddings.norm(dim=-1, keepdim=True)
                image_feature_embeddings /= norm 

            class_name = transform_class_name(fol_name)
            image_embeddings[class_name] = image_feature_embeddings
            end = time.time()
            
            ### For time-keeping purposes -> Can be removed ###
            global total_gpu_batching_time
            total_gpu_batching_time += (end - start)

        except Exception:
            logger.exception(f"Failed to encode image - folder path: {folder_path}")
            continue
        logger.info("FINISHED embedding dataset.")
    return image_embeddings

def setup():

    ### Checking if dataset directory exists ###
    dataset_dir = os.getenv("DATASET_DIRECTORY")

    if not os.path.exists(dataset_dir): 
        logger.error(f"Dataset Directory does not exist: {dataset_dir}")
        raise FileNotFoundError("Dataset Directory does not exist")

    if not isinstance(dataset_dir, str):
        logger.error(f"Dataset Directory is not a string: {dataset_dir}")
        raise TypeError("Dataset Directory is the incorrect data type")

    ### PRE-COMPUTED EMBEDDINGS ###
    cache_path = "image_embeddings.pt"

    ### Load embeddings from file ###
    image_embeddings = load_embeddings(cache_path)

    ### If embeddings file does not already exist ###
    if image_embeddings is None:
        ### Manually create embeddings ###
        image_embeddings = add_image_embeddings(dataset_dir)
        save_embeddings_to_file(image_embeddings, cache_path)
    
    ### Check if embeddings were successfully calculated ###
    if image_embeddings is not None:
        return image_embeddings

    ### Unsuccessful embedding calculations ###
    return None



