#!/bin/bash

# SCRIPT TO RUN TRAINING DATASET and generate new embeddings
source .venv/bin/activate
echo "Command to get dataset embeddings from directory called dataset"
cd ../../
python -m models.image_recognition.image_recog.image_recog_models.model_train
echo "Dataset embeddings saved in image_recog/cache"

echo "Embeddings file BELOW"
ls models/image_recognition/image_recog/cache
