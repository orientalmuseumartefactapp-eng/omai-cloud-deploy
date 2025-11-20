import 'package:flutter/material.dart';

class UnrecognisedScreen extends StatelessWidget {
  const UnrecognisedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Not Recognised")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            const Text(
              "We couldn't recognise the artefact.",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              "Common reasons include poor lighting, blur, or the artefact not being fully in view.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, "/camera");
              },
              child: const Text("Retake Photo"),
            ),
          ],
        ),
      ),
    );
  }
}
