import torch
import clip
from PIL import Image
import os
from dotenv import load_dotenv, dotenv_values

load_dotenv()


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

dataset_dir = os.getenv("DATASET_DIRECTORY")
fol_names = []
image_embeddings = {}
text_embeddings = {}

### Iterate through file directory ###
for fol_name in os.listdir(dataset_dir):
    folder_path = os.path.join(dataset_dir, fol_name)
    if os.path.isdir(folder_path):
        fol_name = fol_name.lower().split("_")
        if fol_name[0] != 'Unknown': # Remove those Unknown Egyptian folders
            fol_names.append(" ".join(fol_name)) # Folder names into one string
print(f"Folder Names:\n{fol_names}")

"""
Using the folder name as the key, create text embeddings for each folder, and image embeddings 
using the images inside the folder
"""


