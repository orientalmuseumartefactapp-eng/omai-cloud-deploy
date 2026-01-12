import 'package:flutter/material.dart';

// Home and Search screens (place in lib/ or create new feature folder)
import 'home_screen.dart';
import 'search_screen.dart';

// Camera feature
import 'features/camera/presentation/camera_screen.dart';
import 'features/camera/presentation/photo_preview_screen.dart';

// Identification feature
import 'features/identification/presentation/processing_screen.dart';
import 'features/identification/presentation/unrecognised_screen.dart';

// Artefact feature
import 'features/artefact/presentation/artefact_identified_screen.dart';
import 'features/artefact/presentation/artefact_details_screen.dart';
import 'features/artefact/presentation/recommendations_screen.dart';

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
      theme: ThemeData(
        primarySwatch: Colors.red,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red.shade700,
          primary: Colors.red.shade700,
        ),
      ),
      initialRoute: '/home', // Start with homepage
      routes: {
        '/home': (context) => const HomeScreen(),
        '/search': (context) => const SearchScreen(),
        '/camera': (context) => const CameraScreen(),
        '/preview': (context) => const PhotoPreviewScreen(),
        '/processing': (context) => const ProcessingScreen(),
        '/unrecognised': (context) => const UnrecognisedScreen(),
        '/identified': (context) => const ArtefactIdentifiedScreen(),
        '/recommendations': (context) => const RecommendationsScreen(),
        '/details': (context) => const ArtefactDetailsScreen(),
      },
    );
  }
}