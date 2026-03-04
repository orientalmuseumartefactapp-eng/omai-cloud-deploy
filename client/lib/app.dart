import 'package:client/common/utils/app_colours.dart';
import 'package:flutter/material.dart';

// Home and Search screens (place in lib/ or create new feature folder)
import 'home_screen.dart';
import 'search_screen.dart';

import 'common/api/identification.dart';

// Camera feature
import 'features/camera/domain/captured_photo.dart';
import 'features/camera/presentation/camera_screen.dart';
import 'features/camera/presentation/photo_preview_screen.dart';

// Identification feature
import 'features/identification/presentation/processing_screen.dart';
import 'features/identification/presentation/unrecognised_screen.dart';

// Artefact feature
import 'features/artefact/presentation/artefact_identified_screen.dart';
import 'features/artefact/presentation/artefact_details_screen.dart';
import 'features/artefact/presentation/recommendations_screen.dart';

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
          seedColor: AppColours.darkRed,
          primary: AppColours.darkRed,
        ),
      ),
      initialRoute: '/home',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/home':
            return MaterialPageRoute(builder: (_) => HomeScreen());
          case '/search':
            return MaterialPageRoute(builder: (_) => const SearchScreen());
          case '/camera':
            return MaterialPageRoute(builder: (_) => const CameraScreen());
          case '/preview':
            final args = settings.arguments;
            if (args is CapturedPhoto) {
              return MaterialPageRoute(
                builder: (_) => PhotoPreviewScreen(photo: args),
              );
            }
            return _missingArgsRoute('Captured photo missing for preview');
          case '/processing':
            final args = settings.arguments;
            if (args is CapturedPhoto) {
              return MaterialPageRoute(
                builder: (_) => ProcessingScreen(photo: args),
              );
            }
            return _missingArgsRoute('Captured photo missing for processing');
          case '/unrecognised':
            return MaterialPageRoute(
              builder: (_) => const UnrecognisedScreen(),
            );
          case '/identified':
            final args = settings.arguments;
            if (args is Map<String, dynamic>) {
              final photo = args['photo'];
              final results = args['results'];

              if (photo is CapturedPhoto) {
                return MaterialPageRoute(
                  builder: (_) => ArtefactIdentifiedScreen(
                    photo: photo,
                    results: results is List<ImageIdentification>
                        ? results
                        : null,
                  ),
                );
              }
            }

            return _missingArgsRoute(
              'Captured photo missing for identified screen',
            );
          case '/recommendations':
            final args = settings.arguments;
            String? priref;

            if (args is Map<String, dynamic> && args['priref'] is String) {
              priref = args['priref'] as String;
            } else if (args is String) {
              priref = args;
            }

            if (priref != null && priref.isNotEmpty) {
              return MaterialPageRoute(
                builder: (_) => RecommendationsScreen(priref: priref!),
              );
            }

            return _missingArgsRoute('priref missing for recommendations');
          case '/details':
            final args = settings.arguments;
            String? priref;

            if (args is Map<String, dynamic> && args['priref'] is String) {
              priref = args['priref'] as String;
            } else if (args is String) {
              priref = args;
            }

            if (priref != null && priref.isNotEmpty) {
              return MaterialPageRoute(
                builder: (_) => ArtefactDetailsScreen(priref: priref!),
              );
            }

            return _missingArgsRoute('priref missing for details');
          default:
            return _missingArgsRoute('Unknown route: ${settings.name}');
        }
      },
    );
  }
}

Route<dynamic> _missingArgsRoute(String message) {
  return MaterialPageRoute(
    builder: (_) => Scaffold(
      appBar: AppBar(title: const Text('Navigation Error')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(message, textAlign: TextAlign.center),
        ),
      ),
    ),
  );
}
