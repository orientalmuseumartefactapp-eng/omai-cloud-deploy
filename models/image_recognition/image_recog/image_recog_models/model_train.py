import os
import time
from concurrent.futures import ThreadPoolExecutor
from itertools import repeat

from pathlib import Path

import logging
# Personal Logging

import cv2
import torch
from dotenv import load_dotenv
from PIL import Image
from pillow_heif import register_heif_opener
from ..clip_model import clip_model

BASE_DIR = Path(__file__).resolve().parents[1] #image_recog/
CACHE_PATH = BASE_DIR / "cache" / "image_embeddings.pt"

CACHE_PATH.parent.mkdir(exist_ok=True)


"""
Purpose: Extract Image Embeddings from dataset and save them in a file called image_embeddings.pt
"""

logger = logging.getLogger(__name__)
load_dotenv()

# https://stackoverflow.com/questions/54395735/how-to-work-with-heic-image-file-types-in-python#69988418
register_heif_opener()  # required to deal with HEIC apple files

# https://docs.python.org/3/howto/logging.html
pil_logger = logging.getLogger("PIL")
pil_logger.setLevel(logging.WARNING)
# Remove filemode='w' if you want the log file to append rather than overwrite each time the program is run


total_gpu_batching_time = 0.0
total_img_embed_time = 0.0


def save_embeddings_to_file(image_embeddings, cache_path=CACHE_PATH):
    try:
        torch.save(image_embeddings, cache_path)
        logger.info(f"Image Dataset Embeddings cached to {cache_path}")
    except Exception:
        logger.exception("Failed to cache embeddings")
    return None


def load_embeddings(cache_path, device):
    if not os.path.exists(cache_path):
        return None

    try:
        start = time.time()
        image_embeddings = torch.load(cache_path, map_location="cpu")

        ### Moving from CPU to GPU ###
        image_embeddings = {key: val.to(device)
                            for key, val in image_embeddings.items()}
        logger.info(f"Loaded cached image embeddings from {cache_path}")

        end = time.time()

        global total_img_embed_time
        total_img_embed_time += (end - start)

        return image_embeddings
    except Exception:
        logger.exception("Failed to load cached embeddings")
        return None


def transform_class_name(folder_name):
    return folder_name.replace("_", " ").lower()


def load_images(model, preprocess, img_path):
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

    # Converting from BGR to RGB
    img_rgb = cv2.cvtColor(cv_img, cv2.COLOR_BGR2RGB)

    ### Model expects Pillow format for preprocess ###
    ### Convert OpenCV into Pillow format ###
    img_pil = Image.fromarray(img_rgb)
    image = preprocess(img_pil)

    return image


def add_image_embeddings(model, preprocess, dataset_dir, device,  max_image_bound=10):
    ### Add each image file to dictionary called image_embeddings ###
    image_embeddings = {}

    for fol_name in os.listdir(dataset_dir):
        folder_path = os.path.join(dataset_dir, fol_name)
        if not os.path.isdir(folder_path):
            continue

        img_paths = [os.path.join(folder_path, file)
                     for file in os.listdir(folder_path)]

        img_paths_len = len(img_paths)
        # If above, then only up to max image bound
        if img_paths_len > max_image_bound:
            img_paths_to_use = img_paths[:max_image_bound]
        else:
            img_paths_to_use = img_paths

        start = time.time()
        ### Multi-threading Image Loading and Preprocessing ###
        # Map fixed model/preprocess to each image path using repeat so executor.map receives iterables of equal length
        with ThreadPoolExecutor(max_workers=os.cpu_count()) as executor:
            preprocessed_images = list(
                executor.map(load_images, repeat(model),
                             repeat(preprocess), img_paths_to_use)
            )
        preprocessed_images = [
            img for img in preprocessed_images if img is not None]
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
            batch = batch.to(device)  # Move to GPU

            with torch.no_grad():

                ### Normalisation of each image ###
                image_feature_embeddings = model.encode_image(batch)

                if image_feature_embeddings.ndim != 2:
                    logger.warning(
                        f"Unexpected embedding shape {image_feature_embeddings.shape} for folder path {folder_path}")

                norm = image_feature_embeddings.norm(dim=-1, keepdim=True)
                zero_mask = norm.squeeze(-1) == 0

                # Check for any zero norms and filter them out of the embeddings
                if zero_mask.any():
                    for i, zero in enumerate(zero_mask):
                        if zero:
                            logger.warning(
                                f"Zero normalisation value encountered in image embeddings of dataset - embedding skipped - folder path: {folder_path}")
                            # raise ValueError("Zero Norm value encountered in image embedding")

                    # Filter out zero-norms
                    image_feature_embeddings = image_feature_embeddings[~zero_mask]

                    if image_feature_embeddings.shape[0] == 0:
                        logger.warning(
                            f"All embeddings are zero-norm, the entire folder {folder_path} has been skipped")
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
            logger.exception(
                f"Failed to encode image - folder path: {folder_path}")
            continue
        logger.info(f"Finished embedding class: {class_name}")
    logger.info(f"FINISHED embedding dataset: ({len(image_embeddings)})")
    return image_embeddings


def setup():

    ### Checking if dataset directory exists ###
    # Docker fallback
    dataset_dir = os.getenv("DATASET_DIR", "/app/dataset")

    if not os.path.exists(dataset_dir):
        logger.error(f"Dataset Directory does not exist: {dataset_dir}")
        raise FileNotFoundError("Dataset Directory does not exist")

    if not isinstance(dataset_dir, str):
        logger.error(f"Dataset Directory is not a string: {dataset_dir}")
        raise TypeError("Dataset Directory is the incorrect data type")

    ### PRE-COMPUTED EMBEDDINGS ###
    cache_path = CACHE_PATH

    ### Load embeddings from file ###
    image_embeddings = load_embeddings(cache_path, clip_model.get_device())

    ### If embeddings file does not already exist ###
    if image_embeddings is None:
        model, preprocess, device = clip_model.get_clip_model()
        ### Manually create embeddings ###
        image_embeddings = add_image_embeddings(
            model, preprocess, dataset_dir, device)
        save_embeddings_to_file(image_embeddings, cache_path)

    ### Check if embeddings were successfully calculated ###
    if image_embeddings is not None:
        return image_embeddings

    ### Unsuccessful embedding calculations ###
    return None

if __name__ == "__main__":
    # If only file is called, logging is setup
    from ..utils.logging_config import setup_logging
    setup_logging()
    logger = logging.getLogger(__name__)

    setup()


