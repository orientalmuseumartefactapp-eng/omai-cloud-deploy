import 'package:flutter/material.dart';

class ArtefactDetailsScreen extends StatelessWidget {
  const ArtefactDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Artefact Details")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 240,
            color: Colors.grey.shade300,
            child: const Center(child: Text("Artefact Image")),
          ),
          const SizedBox(height: 20),
          const Text(
            "Artefact Name",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            "This is a description of the artefact. It will contain historical context and relevant info.",
          ),
          const SizedBox(height: 20),
          const Text(
            "Location: Gallery 3A",
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
