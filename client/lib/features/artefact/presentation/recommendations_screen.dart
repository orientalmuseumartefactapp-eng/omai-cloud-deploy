import 'package:client/common/api/recommendation.dart';
import 'package:client/common/api/iiif_manifest.dart';
import 'package:client/common/services/api_service.dart';
import 'package:client/common/services/iiif_service.dart';
import 'package:flutter/material.dart';

class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({required this.priref, super.key});

  final String priref;

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  late final Future<List<Recommendation>> _recommendationsFuture;
  final Map<String, Future<Uri>> _thumbnailFutures = {};
  final Map<String, Future<IiifManifest>> _manifestFutures = {};

  @override
  void initState() {
    super.initState();
    _recommendationsFuture = ApiService.fetchRecommendation(widget.priref, 3);
  }

  Future<Uri> _thumbnailFor(String priref) {
    return _thumbnailFutures.putIfAbsent(
      priref,
      () => IIIFService().fetchArtefactThumbnail(priref),
    );
  }

  Future<IiifManifest> _manifestFor(String priref) {
    return _manifestFutures.putIfAbsent(
      priref,
      () => IIIFService().fetchArtefactManifest(priref),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        title: const Text("Recommendations"),
        elevation: 0,
        actions: [
          // Home button with label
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
      body: Column(
        children: [
          // Header section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.red.shade700,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                const Icon(Icons.recommend, size: 48, color: Colors.white),
                const SizedBox(height: 12),
                const Text(
                  "Recommended based on your interests",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Artefact ID: ${widget.priref}",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),

          // AI info banner
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "AI-generated recommendations",
                    style: TextStyle(color: Colors.blue.shade900, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),

          // Recommendations list
          Expanded(
            child: FutureBuilder<List<Recommendation>>(
              future: _recommendationsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Failed to load recommendations',
                        style: TextStyle(color: Colors.red.shade700),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                final recommendations = snapshot.data ?? [];

                if (recommendations.isEmpty) {
                  return const Center(
                    child: Text('No recommendations available'),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: recommendations.length,
                  itemBuilder: (context, index) {
                    final recommendation = recommendations[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            "/details",
                            arguments: {'priref': recommendation.priref},
                          );
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              // Thumbnail
                              FutureBuilder<Uri>(
                                future: _thumbnailFor(recommendation.priref),
                                builder: (context, thumbSnapshot) {
                                  Widget child;
                                  if (thumbSnapshot.connectionState ==
                                          ConnectionState.done &&
                                      thumbSnapshot.hasData) {
                                    child = ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        thumbSnapshot.data!.toString(),
                                        width: 80,
                                        height: 80,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(
                                              Icons.image_not_supported,
                                            ),
                                      ),
                                    );
                                  } else if (thumbSnapshot.hasError) {
                                    child = const Icon(
                                      Icons.image_not_supported,
                                    );
                                  } else {
                                    child = const Center(
                                      child: SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    );
                                  }

                                  return Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: child,
                                  );
                                },
                              ),

                              const SizedBox(width: 16),

                              // Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    FutureBuilder<IiifManifest>(
                                      future: _manifestFor(
                                        recommendation.priref,
                                      ),
                                      builder: (context, manifestSnapshot) {
                                        final label = manifestSnapshot.hasData
                                            ? manifestSnapshot.data!.label
                                            : 'Artefact ${recommendation.priref}';

                                        return Text(
                                          label,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.lightbulb_outline,
                                          size: 16,
                                          color: Colors.amber.shade700,
                                        ),
                                        const SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            'Similarity ${(recommendation.similarity * 100).toStringAsFixed(1)}%',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Colors.grey.shade700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
