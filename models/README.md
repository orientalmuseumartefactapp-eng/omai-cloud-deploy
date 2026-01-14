# AI MODELS
## Image Classifier
+ Likely to use CLIP embeddings with nearest neighbours due to small sample size of each class

# How to use?

## How to install?

Go to the _models_ folder through your terminal

Type in:
```python
python -m venv .venv
source .venv/bin/activate
pip install -e .
```
If not using UV, (which most of you are not), do:
```python
$ pip install git+https://github.com/openai/CLIP.git
```

This should allow you to emulate the virtual environment and also edit the code
_You can skip the next instruction if you have already done `pip install -e .`.
If using for frozen, finished build:
```python
pip install .
```
instead of 
```python
pip install -e .
```


## How to run?
```bash
python3 model.py ${image_path}
```
E.g. 

### Test Case 1 - Feel free to follow along (Test Image has already been provided so just copy and paste)
#### Instruction to run in terminal in the folder called models
`python3 model.py IMG_0423.HEIC`

#### Expected Result
`Successfully found similarities: [('statue of the vizier paser', 1.0), ('unknown egypt 3', 0.91357421875), ('figure of imsety', 0.8994140625)]`
If you see *statue of the vizier paser*, that means the model has successfully identified the image

### Test Case 2:
#### Instruction to run in terminal in the folder called models
`python3 model.py IMG_0988.jpeg`

#### Expected Result:
`Successfully found similarities: [('wooden draidel', 1.0009765625), ('bronze jian', 0.78564453125), ('chinese buddhism', 0.7646484375)]`

If you see the *wooden draidel*, then the model has successfully identified the image.

To see true run-time performance, run the program twice since the second time uses cached files.
+ Therefore just run these instructions again

To see **overall time taken**:
`time python3 model.py IMG_0988.jpeg`
`time python3 model.py IMG_0423.HEIC`

The time at the end is the total time taken


---

# Analysis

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
## Current timings:
+ Time taken to load model: 1.6673569679260254                                 
+ Time taken for Cosine Similarity Computation: 0.11633992195129395            
+ Time taken to find 3 predictions: 2.09808349609375e-05                       
+ Time taken for GPU Batching and Normalisation: 0.0                           
+ Time taken for Image Embeddings: 0.02067708969116211                         
                                                                               
`python3 model.py IMG_0423.HEIC  3.13s user 0.76s system 114% cpu 3.389 total` 


 
---

# CURRENT BRANCH: image-classification-model-2








