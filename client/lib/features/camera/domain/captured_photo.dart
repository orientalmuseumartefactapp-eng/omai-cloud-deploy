import 'dart:typed_data';

/// Simple container for a captured photo so it can be passed between routes.
class CapturedPhoto {
  const CapturedPhoto({required this.bytes, this.filePath, this.mimeType});

  final Uint8List bytes;
  final String? filePath;
  final String? mimeType;

  /// Placeholder to keep navigation working before real capture is wired.
  factory CapturedPhoto.placeholder() {
    return CapturedPhoto(bytes: Uint8List(0), mimeType: 'image/jpeg');
  }

  bool get hasBytes => bytes.isNotEmpty;
}
