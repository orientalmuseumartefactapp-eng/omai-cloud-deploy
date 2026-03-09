import 'dart:io';

enum AppFlavor { dev, production }

class FlavorConfig {
  final String baseUrl;
  final AppFlavor flavor;
  final double minIdentificationConfidence;
  static late FlavorConfig shared;

  FlavorConfig({
    required this.baseUrl,
    required this.flavor,
    required this.minIdentificationConfidence,
  });

  factory FlavorConfig.dev() {
    return FlavorConfig.shared = FlavorConfig(
      baseUrl: 'http://localhost:3000',
      flavor: AppFlavor.dev,
      minIdentificationConfidence: 0.80,
    );
  }

  factory FlavorConfig.production() {
    return FlavorConfig.shared = FlavorConfig(
      baseUrl:
          'https://omai-deploy-production.up.railway.app/', // Local IP address - CHANGE
      flavor: AppFlavor.production,
      minIdentificationConfidence: 0.65,
    );
  }
}
