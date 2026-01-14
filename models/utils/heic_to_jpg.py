from dotenv import load_dotenv, dotenv_values
import os
from PIL import Image
from pillow_heif import register_heif_opener

load_dotenv()
register_heif_opener()

def convert_heic_to_jpg(delete_original=True, quality=95):
    dataset_dir = os.getenv("DATASET_DIRECTORY")
    for root, dirs, files in os.walk(dataset_dir):
        for file in files:
            ext = os.path.splitext(file)[1].lower()
            if ext in (".heic", ".heif"):
                heic_path = os.path.join(root, file)
                jpg_path = os.path.splitext(heic_path)[0] + ".jpg"
                
                try:
                    with Image.open(heic_path) as img:
                        img = img.convert("RGB")
                        img.save(jpg_path, "JPEG", quality=quality, subsampling=0)
                    print(f"Converted {heic_path} → {jpg_path}")
                    
                    if delete_original:
                        os.remove(heic_path)
                        print(f"Deleted original: {heic_path}")
                        
                except Exception as e:
                    print(f"Failed to convert {heic_path}: {e}")
convert_heic_to_jpg(True, 95)
