import 'dart:convert';
import 'dart:io';

import 'package:client/common/api/iiif_manifest.dart';
import "package:http/http.dart" as http;

class IIIFService {
  String _buildManifestUrl(String priref) {
    final cleanId = priref.padLeft(5, '0');
    final match = RegExp(r'^((..)(..).*)$').firstMatch(cleanId);

    if (match == null) {
      throw ArgumentError('Invalid artefact id: $cleanId');
    }

    final p1 = match.group(2);
    final p2 = match.group(3);

    return 'https://iiif.durham.ac.uk/manifests/trifle/museum/object/$p1/$p2/$cleanId/manifest';
  }

  Future<IiifManifest> fetchArtefactManifest(String priref) async {
    String manifestUrl = _buildManifestUrl(priref);
    final iiifResponse = await http.get(Uri.parse(manifestUrl));

    if (iiifResponse.statusCode != 200) {
      throw HttpException('Couldn\'t fetch manifest from IIIF server');
    }

    return IiifManifest.fromJson(jsonDecode(iiifResponse.body));
  }

  Future<Uri> fetchArtefactThumbnail(String priref) async {
    String manifestUrl = _buildManifestUrl(priref);
    final iiifResponse = await http.get(Uri.parse(manifestUrl));

    if (iiifResponse.statusCode != 200) {
      throw HttpException('Couldn\'t fetch manifest from IIIF server');
    }

    final decoded = jsonDecode(iiifResponse.body) as Map<String, dynamic>;

    final sequences = decoded['sequences'];
    if (sequences is! List || sequences.isEmpty) {
      throw const FormatException('Missing sequences in IIIF manifest');
    }

    for (final sequence in sequences) {
      if (sequence is! Map<String, dynamic>) continue;

      final canvases = sequence['canvases'];
      if (canvases is! List || canvases.isEmpty) {
        continue;
      }

      for (final canvas in canvases) {
        if (canvas is! Map<String, dynamic>) continue;

        final thumbnail = canvas['thumbnail'];
        if (thumbnail is String && thumbnail.isNotEmpty) {
          return Uri.parse(thumbnail);
        }

        if (thumbnail is Map && thumbnail['@id'] is String) {
          return Uri.parse(thumbnail['@id'] as String);
        }

        // Fallback to first image resource if no explicit thumbnail is provided.
        final images = canvas['images'];
        if (images is List && images.isNotEmpty) {
          final resource = images.first;
          if (resource is Map<String, dynamic>) {
            final resourceBody = resource['resource'];
            if (resourceBody is Map && resourceBody['@id'] is String) {
              return Uri.parse(resourceBody['@id'] as String);
            }
          }
        }
      }
    }

    throw const FormatException('Thumbnail not found in IIIF manifest');
  }
}
