import os
import time
from concurrent.futures import ThreadPoolExecutor
from itertools import repeat
from torchvision import transforms
import random

from pathlib import Path

import logging
# Personal Logging

import cv2
import torch
from dotenv import load_dotenv
from PIL import Image
from pillow_heif import register_heif_opener
from ..clip_model import clip_model

BASE_DIR = Path(__file__).resolve().parents[1]  # image_recog/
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


def augmentation_on_images():
    augmentation_pipeline = transforms.Compose([
        transforms.RandomResizedCrop(
            224, scale=(0.8, 1.0)),  # Slight zoom/crop
        transforms.RandomHorizontalFlip(
            p=0.5),             # Horizontal variety
        transforms.ColorJitter(
            brightness=0.2, contrast=0.2),  # Lighting variety
        transforms.RandomRotation(degrees=15),              # Angle variety
    ])
    return augmentation_pipeline


AUG_PIPELINE = augmentation_on_images()


def get_augmented_batch(img_pil, preprocess, num_variations=10):
    pipeline = augmentation_on_images()
    augmented_tensors = []

    for _ in range(num_variations):
        # Apply random transformations
        aug_img = pipeline(img_pil)
        # Apply CLIP's specific preprocessing (resize, normalise, etc.)
        augmented_tensors.append(preprocess(aug_img))

    return torch.stack(augmented_tensors)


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
        image_embeddings = torch.load(cache_path, map_location="cpu")

        ### Moving from CPU to GPU ###
        image_embeddings = {key: val.to(device)
                            for key, val in image_embeddings.items()}
        logger.info(f"Loaded cached image embeddings from {cache_path}")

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


def add_image_embeddings(model, preprocess, dataset_dir, device,  max_image_bound=10, min_image_bound=3, num_augmentations=5):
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

        final_batch = []
        if img_paths_len < min_image_bound:
            # For each real image, create 5-10 augmented versions
            for img_tensor in preprocessed_images:
                final_batch.append(img_tensor)  # Add original
                for _ in range(num_augmentations):
                    # Apply augmentation to the PIL image before it was preprocessed
                    final_batch.append(AUG_PIPELINE(img_tensor))
        else:
            final_batch = preprocessed_images

        try:
            ### GPU BATCHING ###
            batch = torch.stack(preprocessed_images)
            batch = batch.to(device)  # Move to GPU

            with torch.no_grad():

                ### Normalisation of each image ###
                image_feature_embeddings = model.encode_image(batch)

                if image_feature_embeddings.ndim != 2:
                    logger.warning(
                        f"Unexpected embedding shape {image_feature_embeddings.shape} for folder path {folder_path}")

                # Calculate the mean (centroid) of image embeddings
                # Reducing the noise of only having classes with 1-2 images
                class_centroid = image_feature_embeddings.mean(
                    dim=0, keepdim=True)

                # normalising centroid vector
                norm = class_centroid.norm(dim=-1, keepdim=True)
                if norm > 0:
                    class_centroid /= norm

            class_name = transform_class_name(fol_name)
            # Storing only centroid embedding
            image_embeddings[class_name] = class_centroid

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
    dataset_dir = os.getenv("DATASET_HOST_PATH", "/app/dataset")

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
