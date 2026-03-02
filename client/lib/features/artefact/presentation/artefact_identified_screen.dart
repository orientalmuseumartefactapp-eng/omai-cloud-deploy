import 'package:client/common/api/identification.dart';
import 'package:client/common/api/iiif_manifest.dart';
import 'package:client/common/services/iiif_service.dart';
import 'package:flutter/material.dart';

import '../../camera/domain/captured_photo.dart';

class ArtefactIdentifiedScreen extends StatefulWidget {
  const ArtefactIdentifiedScreen({
    required this.photo,
    this.results,
    super.key,
  });

  final CapturedPhoto photo;
  final List<ImageIdentification>? results;

  @override
  State<ArtefactIdentifiedScreen> createState() =>
      _ArtefactIdentifiedScreenState();
}

class _ArtefactIdentifiedScreenState extends State<ArtefactIdentifiedScreen> {
  late final Future<IiifManifest?> _manifestFuture;
  late final ImageIdentification? _bestIdentification;

  @override
  void initState() {
    super.initState();
    _bestIdentification = _highestConfidence(widget.results);
    _manifestFuture = _loadManifest();
  }

  Future<IiifManifest?> _loadManifest() async {
    final best = _bestIdentification;
    if (best == null) return null;
    final service = IIIFService();
    return service.fetchArtefactManifest(best.priref);
  }

  ImageIdentification? _highestConfidence(List<ImageIdentification>? results) {
    if (results == null || results.isEmpty) return null;
    return results.reduce((a, b) => a.confidence >= b.confidence ? a : b);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        title: const Text("Identified"),
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              );
            },
            icon: const Icon(Icons.home, color: Colors.white),
            label: const Text('Home', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: FutureBuilder<IiifManifest?>(
        future: _manifestFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Unable to load artefact details.',
                  style: TextStyle(color: Colors.red.shade700, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final manifest = snapshot.data;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 280,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: widget.photo.hasBytes
                          ? Image.memory(
                              widget.photo.bytes,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              color: Colors.grey.shade200,
                              alignment: Alignment.center,
                              child: const Text(
                                "No image available",
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Text(
                    manifest?.label ?? 'Artefact',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade900,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 18,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "AI-generated recommendations",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      manifest?.description ??
                          'Description unavailable for this artefact.',
                      style: const TextStyle(fontSize: 15, height: 1.5),
                    ),
                  ),

                  const SizedBox(height: 32),

                  ElevatedButton.icon(
                    onPressed: () {
                      if (_bestIdentification == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'No artefact ID available for recommendations',
                            ),
                          ),
                        );
                        return;
                      }

                      Navigator.pushNamed(
                        context,
                        '/recommendations',
                        arguments: {'priref': _bestIdentification!.priref},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(
                      Icons.lightbulb_outline,
                      size: 24,
                      color: Colors.white,
                    ),
                    label: const Text(
                      "View Recommendations",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  OutlinedButton.icon(
                    onPressed: () {
                      _showFeedbackDialog(context);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: Colors.red.shade700, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: Icon(
                      Icons.cancel_outlined,
                      color: Colors.red.shade700,
                      size: 24,
                    ),
                    label: Text(
                      "DO NOT ACCEPT",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  TextButton(
                    onPressed: () {
                      if (_bestIdentification == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'No artefact ID available for details',
                            ),
                          ),
                        );
                        return;
                      }

                      Navigator.pushNamed(
                        context,
                        '/details',
                        arguments: {'priref': _bestIdentification!.priref},
                      );
                    },
                    child: Text(
                      "View Full Details →",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showFeedbackDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Identification Rejected"),
          content: const Text(
            "We're sorry the identification wasn't correct. Would you like to:\n\n• Try scanning again\n• Report this issue\n• Browse the collection manually",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushReplacementNamed(context, '/camera');
              },
              child: const Text("Scan Again"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushReplacementNamed(context, '/search');
              },
              child: const Text("Browse Collection"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home',
                  (route) => false,
                );
              },
              child: const Text("Go Home"),
            ),
          ],
        );
      },
    );
  }
}
