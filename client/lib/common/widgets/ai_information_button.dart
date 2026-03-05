import 'package:client/common/utils/app_colours.dart';
import 'package:flutter/material.dart';

class AIInformationButton extends StatelessWidget {
  final Color? iconColor;
  final double iconSize;

  const AIInformationButton({super.key, this.iconColor, this.iconSize = 20.0});

  void _showAIInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(Icons.psychology, color: AppColours.darkRed),
              const SizedBox(width: 10),
              const Text("How it works"),
            ],
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: [
                _buildInfoSection(
                  "Visual Recognition",
                  "Our system analyses the shapes, textures, and patterns in your photo to match them against our museum database.",
                ),
                const SizedBox(height: 16),
                _buildInfoSection(
                  "Confidence Scores",
                  "The AI provides several possibilities. We show you the result with the highest mathematical confidence.",
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "GOT IT",
                style: TextStyle(
                  color: AppColours.strongRed,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInfoSection(String title, String body) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text(body, style: TextStyle(color: Colors.grey.shade700, height: 1.4)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.info_outline,
        size: iconSize,
        color: iconColor ?? Colors.grey.shade600,
      ),
      onPressed: () => _showAIInfoDialog(context),
      tooltip: "Learn about AI identification",
      constraints: const BoxConstraints(), // Removes extra padding
      padding: EdgeInsets.zero,
    );
  }
}
