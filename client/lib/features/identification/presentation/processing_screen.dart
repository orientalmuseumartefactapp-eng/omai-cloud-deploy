import 'dart:convert';

import 'package:client/common/api/identification.dart';
import 'package:client/common/services/api_service.dart';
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
      final results = await ApiService.fetchIdentification(widget.photo.bytes);
      if (!mounted) return;

      final bestMatch = results.reduce(
        (a, b) => a.confidence >= b.confidence ? a : b,
      );
      final minConfidence = FlavorConfig.shared.minIdentificationConfidence;

      if (bestMatch.confidence < minConfidence) {
        Navigator.pushReplacementNamed(context, "/unrecognised");
        return;
      }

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
}
