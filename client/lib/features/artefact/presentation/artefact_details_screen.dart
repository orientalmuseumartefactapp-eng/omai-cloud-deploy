import 'package:client/common/api/iiif_manifest.dart';
import 'package:client/common/services/iiif_service.dart';
import 'package:flutter/material.dart';

class ArtefactDetailsScreen extends StatefulWidget {
  const ArtefactDetailsScreen({required this.priref, super.key});

  final String priref;

  @override
  State<ArtefactDetailsScreen> createState() => _ArtefactDetailsScreenState();
}

class _ArtefactDetailsScreenState extends State<ArtefactDetailsScreen> {
  late final Future<IiifManifest> _manifestFuture;
  late final Future<Uri> _thumbnailFuture;

  @override
  void initState() {
    super.initState();
    final service = IIIFService();
    _manifestFuture = service.fetchArtefactManifest(widget.priref);
    _thumbnailFuture = service.fetchArtefactThumbnail(widget.priref);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        title: const Text("Artefact Details"),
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
      body: FutureBuilder<IiifManifest>(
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
          if (manifest == null) {
            return const Center(child: Text('No details available.'));
          }

          return ListView(
            padding: EdgeInsets.zero,
            children: [
              // Artefact Image
              FutureBuilder<Uri>(
                future: _thumbnailFuture,
                builder: (context, thumbSnapshot) {
                  Widget child;
                  if (thumbSnapshot.connectionState == ConnectionState.done &&
                      thumbSnapshot.hasData) {
                    child = Image.network(
                      thumbSnapshot.data!.toString(),
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _imageFallback(),
                    );
                  } else if (thumbSnapshot.hasError) {
                    child = _imageFallback();
                  } else {
                    child = const Center(
                      child: SizedBox(
                        width: 32,
                        height: 32,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  }

                  return Container(
                    height: 300,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: child,
                  );
                },
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Artefact Name
                    Text(
                      manifest.label,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade900,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Description Section
                    _buildSection(
                      title: "Description",
                      content: manifest.description,
                    ),

                    const SizedBox(height: 24),

                    // Action Buttons
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/recommendations',
                          arguments: {'priref': widget.priref},
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.recommend, color: Colors.white),
                      label: const Text(
                        "Similar Items",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Reference: ${widget.priref}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.red.shade900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: const TextStyle(
            fontSize: 15,
            height: 1.6,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _imageFallback() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image, size: 80, color: Colors.grey),
          SizedBox(height: 8),
          Text("Artefact Image", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
