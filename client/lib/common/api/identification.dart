class ImageIdentification {
  final String priref;
  final double confidence;

  const ImageIdentification({required this.priref, required this.confidence});

  factory ImageIdentification.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('priref') || !json.containsKey('confidence')) {
      throw const FormatException('Missing identification fields');
    }

    // Accept numbers or numeric strings to avoid runtime cast errors from the API.
    final priref = json['priref'].toString();
    final confidenceValue = json['confidence'];
    final confidence = confidenceValue is num
        ? confidenceValue.toDouble()
        : double.tryParse(confidenceValue.toString());

    if (confidence == null) {
      throw const FormatException('Invalid confidence value');
    }

    return ImageIdentification(priref: priref, confidence: confidence);
  }
}
