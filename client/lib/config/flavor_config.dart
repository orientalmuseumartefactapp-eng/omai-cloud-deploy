import 'dart:io';

enum AppFlavor { dev, production }

class FlavorConfig {
  final String baseUrl;
  final AppFlavor flavor;
  static late FlavorConfig shared;

  FlavorConfig({required this.baseUrl, required this.flavor});

  factory FlavorConfig.dev() {
    return FlavorConfig.shared = FlavorConfig(
      baseUrl: Platform.isAndroid
          ? 'http://10.0.2.2:3000'
          : 'http://localhost:3000',
      flavor: AppFlavor.dev,
    );
  }

  factory FlavorConfig.production() {
    return FlavorConfig.shared = FlavorConfig(
      baseUrl: '',
      flavor: AppFlavor.production,
    );
  }
}
