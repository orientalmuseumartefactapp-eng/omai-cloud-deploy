import logging
import os
import sys

from image_recog import model_train as model
from image_recog import image_recog_user_img_model as user_model

# SETTING UP LOGGING
logger = logging.getLogger(__name__)
logging.basicConfig(
    format="%(asctime)s - %(levelname)s - %(message)s",
    filename="image_recognition.log",
    encoding="utf-8",
    level=logging.DEBUG,
    filemode="w",
)


def filepath_input(argv):
    img_input_path = argv[1]
    if len(sys.argv) != 2:
        # Run one at a time
        print("ERROR: Invalid No. of Arguments")
        print("EXAMPLE USAGE: python3 main.py ABCD123.jpg")
    if len(img_input_path) == 0 or not os.path.exists(img_input_path):
        logger.error(f"Invalid input image path - {img_input_path}")
        raise FileNotFoundError("Invalid Input Image Path")
    return img_input_path

def convert_file_to_image(img_input_path):
    try:
        with open(img_input_path, "rb") as file:
            img_bytes = file.read() # Convert into bytes
            return img_bytes
    except Exception:
        logger.exception("Image unable to be read")
        return None



def image_recog_model_setup():
    image_embeddings = model.setup()
    if image_embeddings is None:
        logger.error("setup() returned none - image embeddings is none")
        raise ValueError("Image Embeddings of Dataset Directory is none")
    return image_embeddings

def image_recog_top_k_results(img_bytes, img_embeddings, top_k_no=3):
    top_k, result = user_model.identify_artefact(img_bytes, image_embeddings=img_embeddings, top_k_no=top_k_no)
    if top_k is not None and result:
        logger.info(f"Successfully found similarities: {top_k}")
        return top_k, result

    if not result:
        logger.error("Unsuccessfully found 0 similarities")
    return None, result

def image_recog_model(argv):
    img_input_path = filepath_input(sys.argv)
    img_bytes = convert_file_to_image(img_input_path)
    img_embeddings = image_recog_model_setup()
    top_k, result = image_recog_top_k_results(img_bytes, img_embeddings, 3)
    print(f"Top Results: {top_k}")
    return top_k, result


def main():
    image_recog_model(sys.argv)

if __name__ == "__main__":
    main()
