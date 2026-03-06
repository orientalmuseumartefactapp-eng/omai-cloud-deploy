from sklearn.metrics.pairwise import cosine_similarity
from pathlib import Path
from pymongo import MongoClient
import numpy as np
import json
from typing import Optional

import time


class RecommenderModel:
    def __init__(self, mongo_host, port, model):
        self.mongo_client = MongoClient(mongo_host, port)
        self.model = model
        self.prirefs = []
        self.descriptions = []
        self.priref_to_index = {}
        self.embeddings: Optional[np.ndarray] = None
        self.sims: np.ndarray = np.empty((0, 0))

    def _try_load_cached(self, out_dir: Path) -> bool:
        prirefs_path = out_dir / "prirefs.json"
        sims_path = out_dir / "sim_matrix.npz"

        if not prirefs_path.exists() or not sims_path.exists():
            return False

        self.prirefs = json.loads(prirefs_path.read_text(encoding="utf-8"))
        self.sims = np.load(sims_path)["sim"]
        self.priref_to_index = {p: i for i, p in enumerate(self.prirefs)}
        return True

    def _load_descriptions(self) -> tuple[list[str], list[str]]:
        collection = self.mongo_client.adlib.artefact_descriptions_v0_1

        # Each retry every 5s so 60s wait time
        max_retries = 12

        for i in range(max_retries):
            # Check if any documents exist
            count = collection.count_documents({})

            if count > 0:
                print(f"Data Found - Loading {count} documents")
                for document in collection.find({}):
                    self.descriptions.append(document["description_text"])
                    self.prirefs.append(str(document["priref"]))

                return self.descriptions, self.prirefs
            print(f"WARNING - Attempt {i + 1}: Empty Database")
            time.sleep(5)

        raise ValueError('Descriptions must be loaded before calculating embeddings. Check if mongoimport script actually ran.')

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
        out_dir = Path("artifacts")
        if self._try_load_cached(out_dir):
            return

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
        out_dir.mkdir(exist_ok=True)
        (out_dir / "prirefs.json").write_text(json.dumps(self.prirefs), encoding="utf-8")
        np.savez_compressed(out_dir / "sim_matrix.npz", sim=self.sims)

    def get_recommendation(self, priref: str, k: int) -> list[tuple[str, float]]:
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

        top_idx = self.sims[priref_i].argsort()[-k:][::-1]
        return [(self.prirefs[j], float(self.sims[priref_i][j])) for j in top_idx]
