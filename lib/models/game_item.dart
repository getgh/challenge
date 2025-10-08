import 'package:flutter/material.dart'; // Add this import

class GameItem {
  final String imagePath;
  final bool isCorrect;
  final Offset position; // Now Offset should be recognized
  final double scale;

  GameItem({
    required this.imagePath,
    this.isCorrect = false,
    required this.position,
    this.scale = 1.0,
  });
}