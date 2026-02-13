import 'package:flutter/material.dart';

import '../../camera/domain/captured_photo.dart';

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
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, "/identified");
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
