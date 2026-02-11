from sentence_transformers import SentenceTransformer
from pymongo import MongoClient
import numpy as np
import json
from typing import Optional

import json

from sentence_transformers import SentenceTransformer
from sklearn.metrics.pairwise import cosine_similarity


class RecommenderModel:
    def __init__(self, mongo_host, port, model):
        self.mongo_client = MongoClient(mongo_host, port)
        self.model = model
        self.prirefs = []
        self.descriptions = []
        self.priref_to_index = {}
        self.embeddings: Optional[np.ndarray] = None
        self.sims: np.ndarray = np.empty((0, 0))

    def _load_descriptions(self) -> tuple[list[str], list[str]]:
        collection = self.mongo_client.adlib.artefact_descriptions_v0_1

        for document in collection.find({}):
            self.descriptions.append(document["description_text"])
            self.prirefs.append(str(document["priref"]))

        return self.descriptions, self.prirefs

    def _calculate_embeddings(self) -> np.ndarray:
        if not self.descriptions:
            raise ValueError(
                'Descriptions must be loaded before calculating embeddings')

        # Encode all descriptions into embeddings
        # (convert_to_numpy=True gives a NumPy array so sklearn cosine_similarity works)
        self.embeddings = self.model.encode(self.descriptions, convert_to_numpy=True,
                                            show_progress_bar=True)

        if self.embeddings is None:
            raise ValueError('Embeddings failed to compute')
        return self.embeddings

    def initialize_model(self):
        self._load_descriptions()
        self._calculate_embeddings()

        for i in range(len(self.prirefs)):
            self.priref_to_index[self.prirefs[i]] = i

        if self.embeddings is None or self.embeddings.size == 0:
            raise ValueError(
                'Embeddings are empty; cannot compute similarity matrix')

        self.sims = cosine_similarity(self.embeddings)
        np.fill_diagonal(self.sims, -1.0)

        # Persist lookup data for reuse without recomputing embeddings
        out_dir = Path("artifacts")
        out_dir.mkdir(exist_ok=True)
        (out_dir / "prirefs.json").write_text(json.dumps(self.prirefs), encoding="utf-8")
        np.savez_compressed(out_dir / "sim_matrix.npz", sim=self.sims)

    def get_recommendation(self, priref: str, k: int) -> list[tuple[str, np.float32]]:
        '''
        get top k recommendations

        :param priref: priref to get recommendations for
        :type priref: str
        :param k: top k recommendations
        :type k: int
        :return: Description
        :rtype: list[str]
        '''
        priref_i = self.priref_to_index[priref]

        top_idx = self.sims[priref_i].argsort()[-k:]
        return [(self.prirefs[j], np.float32(self.sims[priref_i][j])) for j in top_idx]


if __name__ == '__main__':
    model = RecommenderModel('localhost', 27017, SentenceTransformer(
        "sentence-transformers/all-MiniLM-L6-v2"))

    model.initialize_model()
    print(model.get_recommendation('10769', 4))
    print(model.get_recommendation('17446', 4))
