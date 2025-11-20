import 'package:flutter/material.dart';

class ArtefactIdentifiedScreen extends StatelessWidget {
  const ArtefactIdentifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Identified")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Artefact image placeholder
            Container(
              height: 200,
              color: Colors.grey.shade300,
              child: const Center(child: Text("Artefact Image")),
            ),
            const SizedBox(height: 16),

            const Text(
              "Artefact Name",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Row(
              children: const [
                Text(
                  "AI-generated recommendations ",
                  style: TextStyle(fontSize: 14),
                ),
                Icon(Icons.info_outline, size: 18),
              ],
            ),

            const SizedBox(height: 16),
            const Text(
              "Recommended Artefacts",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView(
                children: [
                  recommendationTile(context, "Artefact A"),
                  recommendationTile(context, "Artefact B"),
                  recommendationTile(context, "Artefact C"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget recommendationTile(BuildContext context, String title) {
    return ListTile(
      onTap: () {
        Navigator.pushNamed(context, "/details");
      },
      leading: Container(
        width: 60,
        color: Colors.grey.shade300,
        child: const Icon(Icons.image),
      ),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
    );
  }
}
