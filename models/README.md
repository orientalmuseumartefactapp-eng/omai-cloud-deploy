# AI MODELS
## Image Classifier
+ Likely to use CLIP embeddings with nearest neighbours due to small sample size of each class

# How to use?

## How to install?
```python
pip install -e .
```
This should allow you to emulate the virtual environment and also edit the code

If using for frozen, finished build:
```python
pip install .
```

## How to run?
```bash
python3 model.py ${image_path}
```
E.g. 
`python3 model.py IMG_3012.HEIC`

To see true run-time performance, run the program twice

## Current Issue
`python3 model.py IMG_0988.jpeg  123.04s user 7.49s system 191% cpu 1:08.19 total`

Length of time is too prolonged, especially if user submits multiple images

### Possible Solution:
+ Parallelisation
+ GPU Batching

| Status | Runtime |
|--------|---------|
|Pre-parallelisation| 1:08:19 |
| Parallelisation and GPU Batching | 28.040 |
| HEIC to JPG conversion | 16.642 |
| Saving Embeddings to Disk | 3.117 |

##### Parallelisation and GPU Batching:
`python3 model.py IMG_0988.jpeg  144.57s user 9.76s system 550% cpu 28.040 total`

### Optimisations
Using PyTorch methods directly rather than alternating between Python loops and PyTorch concepts
+ 5% reduction in runtime

### Bottleneck
+ Time taken to load model: 1.7126948833465576
+ Time taken for Cosine Similarity Computation: 0.11911392211914062
+ Time taken to find 3 predictions: 2.6226043701171875e-05
+ Time taken for GPU Batching and Normalisation: 2.081798791885376
+ Time taken for Image Embeddings: *23.47900390625*

I have attempted to optimise the image preprocesssing/embedding calculations by using opencv instead of pillow since it is faster, but OpenCV does not support HEIC format, so I am reliant on Pillow for this, reducing my optimal speeds.

Therefore, since CLIP already downsamples the image to 224x224 and normalises heavily, any information lost between HEIC and JPG conversion is worth it for the increase in performance

By converting the HEIC to JPG within the dataset, I have reduced the bottleneck by up to 50%
+ Time taken to load model: 1.679487943649292
+ Time taken for Cosine Similarity Computation: 0.11572790145874023
+ Time taken to find 3 predictions: 2.7894973754882812e-05
+ Time taken for GPU Batching and Normalisation: 2.055058240890503
+ Time taken for Image Embeddings: 11.490679502487183

##### HEIC to JPG Conversion - Data pre-processing:
`python3 model.py IMG_0988.jpeg  43.74s user 4.39s system 289% cpu 16.642 total`

## Comparison

| Method                                 | Load Model (s) | Cosine Similarity (s) | Find 3 Predictions (s) | GPU Batching & Normalisation (s) | Image Processing and Embeddings (s) |
|----------------------------------------|----------------|-----------------------|------------------------|---------------------------------|---------------------|
| HEIC at runtime                         | 1.7127         | 0.1191                | 0.00002623             | 2.0818                          | 23.4790             |
| Pre-conversion of HEIC to JPG before runtime | 1.6795         | 0.1157                | 0.00002789             | 2.0551                          | 11.4907             |


## Saved Embeddings to Disk
By saving the embeddings into a file, then each time the program runs, the dataset embeddings do not have to be re-compiled and recalculated.
Instead, the embeddings are loaded from the file.

Time taken to load model: 1.6498618125915527
Time taken for Cosine Similarity Computation: 0.12147974967956543
Time taken to find 3 predictions: 2.8848648071289062e-05
Time taken for GPU Batching and Normalisation: 0.0 - This is 0 since the method is no longer called
Time taken for Image Embeddings: 0.015266180038452148

`python3 model.py IMG_0988.jpeg  2.45s user 0.71s system 101% cpu 3.117 total`

Now, the bottleneck has entirely disappeared.

# Issues remaining:
+ Time for model to load is the bottleneck
    + If the model is continuously running, then this will no longer be a bottleneck
    + Loading is a one-time cost
+ Is the time for cosine similarity able to be reduced?


### NEW ISSUES:
Despite targeting optimisation of the cosine similarity, it led to a decrease in accuracy

Therefore, I have gone back a few commits where my detection was much better, at the slight expense of milliseconds

# CURRENT BRANCH: image-classification-model-2
## Current timings:
+ Time taken to load model: 1.6673569679260254
+ Time taken for Cosine Similarity Computation: 0.11633992195129395
+ Time taken to find 3 predictions: 2.09808349609375e-05
+ Time taken for GPU Batching and Normalisation: 0.0
+ Time taken for Image Embeddings: 0.02067708969116211

`python3 model.py IMG_0423.HEIC  3.13s user 0.76s system 114% cpu 3.389 total`
