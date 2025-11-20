import 'package:flutter/material.dart';
import 'features/camera/presentation/camera_screen.dart';
import 'features/camera/presentation/photo_preview_screen.dart';
import 'features/identification/presentation/processing_screen.dart';
import 'features/identification/presentation/unrecognised_screen.dart';
import 'features/artefact/presentation/artefact_identified_screen.dart';
import 'features/artefact/presentation/artefact_details_screen.dart';

void main() {
  runApp(const MuseumApp());
}

class MuseumApp extends StatelessWidget {
  const MuseumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Oriental Museum App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/camera', // starting screen
      routes: {
        '/camera': (context) => const CameraScreen(),
        '/preview': (context) => const PhotoPreviewScreen(),
        '/processing': (context) => const ProcessingScreen(),
        '/unrecognised': (context) => const UnrecognisedScreen(),
        '/identified': (context) => const ArtefactIdentifiedScreen(),
        '/details': (context) => const ArtefactDetailsScreen(),
      },
    );
  }
}
