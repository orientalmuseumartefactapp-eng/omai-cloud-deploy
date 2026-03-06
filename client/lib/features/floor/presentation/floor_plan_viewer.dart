import 'package:client/features/floor/models/floor_model.dart';
import 'package:client/features/floor/presentation/floor_legend.dart';
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class FloorPlanScreen extends StatelessWidget {
  const FloorPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Oriental Museum'),
        backgroundColor: Colors.white, // Matching your theme
      ),
      body: Column(
        children: [
          Expanded(
            child: const ModelViewer(
              src: 'assets/OMAI_floor_plan.glb',
              alt: "A 3D floor plan of the Oriental Museum",
              autoRotate: false,
              cameraControls: true,
            ),
          ),
          FloorLegendBar(floors: OrientalBuilding.floors),
        ],
      ),
    );
  }
}
