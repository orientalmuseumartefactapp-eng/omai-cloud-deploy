import time
import clip
import torch

_model = None
_preprocess = None
_device = None

def get_device():
    global _device
    if _device is not None:
        return _device
    ### SETTING UP GPU USAGE ON MAC ###
    #https://developer.apple.com/metal/pytorch/
    _device = "cpu"
    if torch.backends.mps.is_available():
        _device = torch.device("mps")
    elif torch.cuda.is_available():
        _device = torch.device("cuda")
    print(f"Device: {_device}")

def get_clip_model():
    global _model, _preprocess, _device
    if _model is None:
        # Model has not already been loaded
        start = time.time()
        _model, _preprocess = clip.load("ViT-B/32", device=_device)
        print(f"CLIP loaded in {time.time() - start:.2f}s on {_device}")
        _model.eval()

    return _model, _preprocess, _device

