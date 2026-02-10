from sentence_transformers import SentenceTransformer
sentences = ["This is an example sentence", "Each sentence is converted"]

model = SentenceTransformer('sentence-transformers/all-MiniLM-L6-v2')
embeddings = model.encode(sentences)
print(embeddings)

import json

from sentence_transformers import SentenceTransformer
from sklearn.metrics.pairwise import cosine_similarity


with open("../data/adlib.artefact_descriptions_v0_1.json", "r", encoding="utf-8") as f:
    data = json.load(f)

descriptions = []
prirefs = []

for x in data:
    descriptions.append(x["description_text"])
    prirefs.append(str(x["priref"]))

# Hugging Face / Sentence-Transformers model (one embedding per description)
model = SentenceTransformer("sentence-transformers/all-MiniLM-L6-v2")

# Encode all descriptions into embeddings
# (convert_to_numpy=True gives a NumPy array so sklearn cosine_similarity works)
X = model.encode(descriptions, convert_to_numpy=True, show_progress_bar=True)

print("MiniLM embedding matrix shape:", X.shape)

# Build lookup: priref -> index
priref_to_index = {}

for i in range(len(prirefs)):
    priref_to_index[prirefs[i]] = i

while True:
    query = input("\nEnter priref (or 'q' to quit): ").strip()

    if query.lower() == "q":
        break

    if query not in priref_to_index:
        print("priref not found. Try again.")
        continue

    i = priref_to_index[query]

    sims = cosine_similarity(X[i].reshape(1, -1), X).flatten() # (384,) → (1, 384)
    sims[i] = -1  # exclude the artefact itself

    top_idx = sims.argsort()[-5:][::-1]

    print("\nQuery priref:", prirefs[i])

    print("Top 5 similar artefacts:")
    for j in top_idx:
        print(" ", prirefs[j], "score =", round(float(sims[j]), 3))
