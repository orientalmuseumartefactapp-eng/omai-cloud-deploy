import 'package:client/config/flavor_config.dart';
import 'package:client/app.dart';
import 'package:flutter/material.dart';

void main() {
  FlavorConfig.production();
  runApp(MuseumApp());
}
