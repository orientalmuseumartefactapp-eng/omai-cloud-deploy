class Recommendation {
  final String priref;
  final double similarity;

  const Recommendation({required this.priref, required this.similarity});

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('priref') || !json.containsKey('similarity')) {
      throw const FormatException('Missing recommendation fields');
    }

    final priref = json['priref'].toString();
    final similarityValue = json['similarity'];
    final similarity = similarityValue is num
        ? similarityValue.toDouble()
        : double.tryParse(similarityValue.toString());

    if (similarity == null) {
      throw const FormatException('Invalid similarity value');
    }

    return Recommendation(priref: priref, similarity: similarity);
  }
}
