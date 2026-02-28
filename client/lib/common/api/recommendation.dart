class Recommendation {
  final String priref;
  final double similarity;

  const Recommendation({required this.priref, required this.similarity});

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'priref': String priref, 'similarity': double similarity} =>
        Recommendation(priref: priref, similarity: similarity),
      _ => throw const FormatException('Failed to load recommendation'),
    };
  }
}
