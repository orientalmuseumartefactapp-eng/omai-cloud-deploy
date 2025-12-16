import torch
import clip


### SETTING UP GPU USAGE ON MAC ###
#https://developer.apple.com/metal/pytorch/
device = "cpu"
if torch.backends.mps.is_available():
    device = torch.device("mps")
elif torch.cuda.is_available():
    device = torch.device("cuda")

model, preprocess = clip.load("ViT-B/32", device=device)
print("CLIP loaded successfully")
print(f"Device: {device}\n")

