import 'dart:convert';

import 'package:client/common/api/identification.dart';
import 'package:client/config/flavor_config.dart';
import 'package:flutter/material.dart';

import '../../camera/domain/captured_photo.dart';
import 'package:http/http.dart' as http;

class ProcessingScreen extends StatefulWidget {
  const ProcessingScreen({required this.photo, super.key});

  final CapturedPhoto photo;

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    _processIdentification();
  }

  Future<void> _processIdentification() async {
    try {
      final results = await fetchIdentification();
      if (!mounted) return;
      Navigator.pushReplacementNamed(
        context,
        "/identified",
        arguments: {'photo': widget.photo, 'results': results},
      );
    } catch (e, stackTrace) {
      debugPrint('Identification error: $e\n$stackTrace');
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, "/unrecognised");
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }

  Future<List<ImageIdentification>> fetchIdentification() async {
    final apiUrl = "${FlavorConfig.shared.baseUrl}/image/identify";
    final request = http.MultipartRequest('POST', Uri.parse(apiUrl));
    request.files.add(
      http.MultipartFile.fromBytes(
        'image',
        widget.photo.bytes,
        filename: 'photo.jpg',
      ),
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
