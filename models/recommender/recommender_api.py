from flask import Flask, request, jsonify
from Recommender import RecommenderModel
from sentence_transformers import SentenceTransformer
from flask_jsonschema_validator import JSONSchemaValidator
import os

mongo_host = os.getenv('MONGO_HOST', 'localhost') 
mongo_port = int(os.getenv('MONGO_PORT', 27017))

model = RecommenderModel(mongo_host, mongo_port, SentenceTransformer(
    "sentence-transformers/all-MiniLM-L6-v2"))
app = Flask(__name__)
JSONSchemaValidator(app=app, root="schemas")

with app.app_context():
    model.initialize_model()
    print("model loaded")


@app.route("/api/recommender/recommend", methods=['GET'])
@app.validate('recommend', 'recommend')
def recommend():
    recom_request = request.json
    return jsonify([{"priref": recom[0], "similarity": recom[1]} for recom in model.get_recommendation(recom_request['priref'], int(recom_request['k']))])


if __name__ == "__main__":
    # Listen on 0.0.0.0 so other containers can see it
    app.run(host='0.0.0.0', port=5001)
