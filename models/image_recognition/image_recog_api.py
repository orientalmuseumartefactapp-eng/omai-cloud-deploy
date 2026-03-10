import os
from werkzeug.utils import secure_filename
from flask import jsonify, request, Flask
from PIL import Image
import io
import logging
import json
from image_recog.image_recog_models import user_img_model as user_model
from image_recog.image_recog_models import model_train as dataset_model
from image_recog.utils.logging_config import setup_logging

# Logging initialised in API file
setup_logging()
logger = logging.getLogger(__name__)
app = Flask(__name__)

API_SECRET_KEY = os.getenv("API_SECRET_KEY", "default-dev-key")


@app.before_request
def require_api_key():
    # Allow CORS preflight requests if applicable
    if request.method == "OPTIONS":
        return
    # Check the API key header
    key = request.headers.get("X-API-KEY")
    if key != API_SECRET_KEY:
        logger.warning(
            f"Unauthorized request to {request.path}. Invalid or missing X-API-KEY.")
        return jsonify({"error": "Unauthorized"}), 401


logger.info("API starting...")

dataset_embeddings = None


def get_dataset_embeddings():
    global dataset_embeddings
    if dataset_embeddings is None:
        # Only load once on first call
        logger.info("Setting up Dataset embeddings")
        dataset_embeddings = dataset_model.setup()
        logger.info("Finished setting up dataset embeddings")

    return dataset_embeddings


def check_extension_of_image(file):
    # Will become redundant when base api is done
    # No need to check filetype
    filename = secure_filename(file.filename)
    ext_from_name = os.path.splitext(filename)[1].lower()

    mime_type = file.content_type
    mime_map = {
        "image/jpeg": ".jpg",
        "image/png": ".png",
        "image/webp": ".webp",
        "image/heic": ".heic",
        "image/heif": ".heif",
    }

    ext_from_mime = mime_map.get(mime_type)

    ### Choose best available ###
    extension = ext_from_mime or ext_from_name

    if extension not in {".jpg", ".jpeg", ".png", ".webp"}:
        logger.error("Unsupported image type")
        return None
    return extension


def process_user_image(image_bytes):
    try:
        unverified_user_image = Image.open(io.BytesIO(image_bytes))

        # Checks file is not corrupted
        unverified_user_image.verify()

        user_image = Image.open(io.BytesIO(image_bytes)).convert("RGB")

    except Exception:
        logger.error(
            "Image verification failed - Corrupted or Unsupported Image")
        return None

    return user_image


def send_user_image_to_model(user_image):
    embeddings = get_dataset_embeddings()
    recognised_artefacts, result = user_model.identify_artefact(
        user_image, embeddings, 3)
    if result:
        return recognised_artefacts
    return None


def process_and_send_user_image(file):
    extension = check_extension_of_image(file)
    if extension is None:
        return "Unsupported image type", 400

    # Convert File object into bytes
    image_bytes = file.read()
    user_image = process_user_image(image_bytes)

    if user_image is None:
        return "Image Verification Failed", 400

    recognised_artefacts = send_user_image_to_model(user_image)

    if recognised_artefacts is None:
        logger.error("Artefacts Identification failed")
        return "Artefact Identification failed", 400

    logger.info(f"Recognised Artefacts: {recognised_artefacts}")
    return recognised_artefacts, 200


@app.route('/api/image/identify', methods=["POST"])
def receive_user_data():

    if "image" not in request.files:
        logger.error("No Image found in ")
        return None
    file = request.files["image"]

    recognised_artefacts = process_and_send_user_image(file)
    if recognised_artefacts is None:
        return "Artefact Identification failed", 400

    res = [
        {'priref': artefact[0], 'confidence': artefact[1]} for artefact in recognised_artefacts[0]]

    return jsonify(res), 200


if __name__ == "__main__":
    logger.info("Pre-loading embeddings at startup")
    get_dataset_embeddings()
    # Listen on 0.0.0.0 so other containers can see it
    app.run()
