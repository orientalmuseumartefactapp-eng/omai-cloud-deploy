import io
import heapq
import time
import logging
from ..utils.logging_config import setup_logging

import torch
from PIL import Image
from pillow_heif import register_heif_opener

from image_recog.clip_model import clip_model

# Model cache
model = None
preprocess = None
device = None

# https://stackoverflow.com/questions/54395735/how-to-work-with-heic-image-file-types-in-python#69988418
register_heif_opener()  # required to deal with HEIC apple files

# https://docs.python.org/3/howto/logging.html
logger = setup_logging()
pil_logger = logging.getLogger("PIL")
pil_logger.setLevel(logging.WARNING)
# Remove filemode='w' if you want the log file to append rather than overwrite each time the program is run

total_gpu_batching_time = 0.0
total_img_embed_time = 0.0


def load_images(img_input):
    if isinstance(img_input, Image.Image):
        # Checks if it is already a PILLOW object
        img = img_input
    else:
        # Converts it from raw bytes if not into a PILLOW
        img = Image.open(io.BytesIO(img_input)).convert("RGB")

    ### Model expects Pillow format for preprocess ###
    _, preprocess, _ = clip_model.get_clip_model()
    image = preprocess(img)

    return image


def cosine_similarity(image_embeddings, artefact_image_features):
    ### COSINE SIMILARITY ###
    cosine_sim_dict = {}

    start = time.time()
    for class_name, class_img_features in image_embeddings.items():
        if not torch.is_tensor(class_img_features):
            # raise TypeError("class_img_feature must be a tensor")
            logger.error(
                f"class_img_features must be a tensor - {class_img_features}")
            # Skip this class
            continue

        if class_img_features.ndim != 2:
            logger.error(
                f"Class_img_embeddings of {class_name} have invalid tensor shape")
            # Skip this class
            continue

        if class_img_features.shape[0] == 0:
            cosine_sim_dict[class_name] = 0.0
            # Skip this class
            continue
        if class_img_features.shape[1] != artefact_image_features.shape[1]:
            logger.error(
                "Embedding Dimension Mismatch: {class_img_features} vs {artefact_image_features}")
            # Skip this class
            continue

        try:

            # Make sure both tensors are on same device - CPU or GPU
            device = artefact_image_features.device
            class_img_features = class_img_features.to(device)

            # Cosine Similarity
            # Keep class_img_Features and artefact_image_Features as same type
            similarities = class_img_features.float() @ artefact_image_features.float().T

            if torch.isnan(similarities).any():
                image_cosine = 0.0
            else:
                image_cosine = similarities.max().item()
            # Cosine similarity - Max value - Tensor converted into number, and if empty, default to 0.0
            cosine_sim_dict[class_name] = image_cosine
        except Exception:
            logger.exception(
                f"Failed cosine similarity calculation for class {class_name}")

    if not cosine_sim_dict:
        logger.error("No valid class embeddings found")
        return None, False
    end = time.time()
    logger.info(f"Time taken for Cosine Similarity Computation: {end - start}")
    return cosine_sim_dict, True


def top_k_confidence(cosine_sim_dict, k):
    # https://www.geeksforgeeks.org/python/python-program-to-find-n-largest-elements-from-a-list/
    start = time.time()
    k = min(k, len(cosine_sim_dict))
    # Top 3 highest confidence scores
    top_k = heapq.nlargest(k, cosine_sim_dict.items(), key=lambda x: x[1])
    end = time.time()
    logger.info(f"Time taken to find {k} predictions: {end - start}")
    logger.info(f"Top {k} Predictions: {top_k}")
    return top_k, True  # Array of tuples


def identify_artefact(artefact_img_bytes, image_embeddings, top_k_no):

    ### INPUT VALIDATION ####
    global model, preprocess, device
    model, preprocess, device = clip_model.get_clip_model()

    try:
        # Accept preprocessed tensors directly; otherwise preprocess from PIL/bytes
        if torch.is_tensor(artefact_img_bytes):
            artefact_image = artefact_img_bytes
        else:
            artefact_image = load_images(artefact_img_bytes)

        if artefact_image.ndim == 3:
            artefact_image = artefact_image.unsqueeze(0)

        artefact_image = artefact_image.to(device)
        with torch.no_grad():
            artefact_image_features = model.encode_image(artefact_image)
            norm = artefact_image_features.norm(dim=-1, keepdim=True)
            if torch.any(norm == 0):
                logger.error(
                    "Zero normalisation value encountered in image embedding")
                return None, False
                # raise ValueError("Zero Norm value encountered in image embedding")
            artefact_image_features /= norm
    except Exception as e:
        logger.exception(f"Failed to process artefact image: {e}")
        return None, False

    cosine_sim_dict, result = cosine_similarity(
        image_embeddings, artefact_image_features)
    if cosine_sim_dict is None or not result:
        logger.warning(
            "cosine_sim_dict is None or cosine_similarity returned False")
        return None, False
    top_k, result = top_k_confidence(cosine_sim_dict, top_k_no)
    return top_k, result


if __name__ == "__main__":
    # If only file is called, logging is setup
    from ..utils.logging_config import setup_logging
    setup_logging()
    logger = logging.getLogger(__name__)
