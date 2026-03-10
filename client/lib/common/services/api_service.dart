import 'dart:convert';
import 'dart:typed_data';

import 'package:client/common/api/identification.dart';
import 'package:client/common/api/recommendation.dart';
import 'package:client/config/flavor_config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<Recommendation>> fetchRecommendation(
    String priref,
    int k,
  ) async {
    final apiUrl = "${FlavorConfig.shared.baseUrl}/recommend";
    debugPrint("sending API request to get recommendation");

    // We are converting this to a POST request because web browsers (unlike Postman)
    // strictly forbid sending a JSON body with a GET request via the Fetch API.
    final request = http.Request('POST', Uri.parse(apiUrl));
    request.headers.addAll({'Content-Type': 'application/json'});

    request.body = jsonEncode({"priref": priref, "k": k});

    final response = await http.Response.fromStream(await request.send());

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to fetch recommendations: ${response.body}');
    }

    final List<dynamic> jsonList = jsonDecode(response.body);
    final results = jsonList
        .map((json) => Recommendation.fromJson(json))
        .toList();

    debugPrint(results.toString());
    return results;
  }

  static Future<List<ImageIdentification>> fetchIdentification(
    Uint8List img,
  ) async {
    final apiUrl = "${FlavorConfig.shared.baseUrl}/image/identify";
    final request = http.MultipartRequest('POST', Uri.parse(apiUrl));
    request.files.add(
      http.MultipartFile.fromBytes('image', img, filename: 'photo.jpg'),
    );

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    // Treat any 2xx as success (API sometimes returns 201)
    if (response.statusCode >= 200 && response.statusCode < 300) {
      debugPrint('Identification response body: ${response.body}');
      final List<dynamic> jsonList = jsonDecode(response.body);
      final results = jsonList
          .map((json) => ImageIdentification.fromJson(json))
          .toList();

      if (results.isEmpty) {
        throw const FormatException('No artefacts returned');
      }

      return results;
    }

    // Log the actual server response so we know why it failed
    debugPrint('Server responded with status code: ${response.statusCode}');
    debugPrint('Server response body: ${response.body}');

    // TODO improve error handling
    throw Exception('Failed to identify image');
  }
}
