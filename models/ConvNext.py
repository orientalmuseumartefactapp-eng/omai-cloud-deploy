from transformers import ConvNextConfig, ConvNextModel
from timm import create_model



configuration = ConvNextConfig()

model = ConvNextModel(configuration)

configuration = model.config
print(f'Configuration: {configuration}')
