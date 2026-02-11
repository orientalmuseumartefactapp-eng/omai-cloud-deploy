import json
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity


with open("../data/adlib.artefact_descriptions_v0_1.json", "r", encoding="utf-8") as f:
    data = json.load(f)

descriptions = []
prirefs = []

for x in data:
    descriptions.append(x["description_text"])
    prirefs.append(str(x["priref"]))

vectorizer = TfidfVectorizer(
    stop_words="english",  # removes "the", "a", etc.
    min_df=2               # ignore words appearing in only 1 artefact, this model doesn't understand synonyms
)
X = vectorizer.fit_transform(descriptions)

print("TF-IDF matrix shape:", X.shape)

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

    sims = cosine_similarity(X[i], X).flatten()
    sims[i] = -1  # exclude itself

    top_idx = sims.argsort()[-5:][::-1] # indices that would sort the array from smallest to largest. Take last 5 and reverse.

    print("\nQuery priref:", prirefs[i])
    # print("Query description:")
    # print(descriptions[i], "\n")

    print("Top 5 similar artefacts:")
    for j in top_idx:
        print(" ", prirefs[j], "score =", round(float(sims[j]), 3))
        #print("   description:")
        # print("  ", descriptions[j], "\n")

