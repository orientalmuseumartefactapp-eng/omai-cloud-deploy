import 'package:flutter/material.dart';

class ProcessingScreen extends StatelessWidget {
  const ProcessingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Simulate processing
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, "/identified");
    });

    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
