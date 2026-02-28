class ImageIdentification {
  final String priref;
  final double confidence;

  const ImageIdentification({required this.priref, required this.confidence});

  factory ImageIdentification.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'priref': String priref, 'confidence': double confidence} =>
        ImageIdentification(priref: priref, confidence: confidence),
      _ => throw const FormatException('Failed to load image identification'),
    };
  }
}
