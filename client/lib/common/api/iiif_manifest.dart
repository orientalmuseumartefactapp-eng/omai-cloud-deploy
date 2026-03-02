class IiifManifest {
  final String label;
  final String description;

  const IiifManifest({required this.label, required this.description});

  factory IiifManifest.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('label') || !json.containsKey('description')) {
      throw const FormatException('Missing manifest fields in IIIF manifest');
    }

    final label = json['label'].toString();
    final description = json['description'].toString();

    return IiifManifest(description: description, label: label);
  }
}
