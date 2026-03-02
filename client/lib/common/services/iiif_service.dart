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
}
