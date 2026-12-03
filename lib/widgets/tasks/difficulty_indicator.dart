import 'package:flutter/material.dart';
import '../../models/difficulty.dart';


class DifficultyIndicator extends StatelessWidget {
  final Difficulty difficulty;

  const DifficultyIndicator({
    super.key,
    required this.difficulty,
  });

  @override
  Widget build(BuildContext context) {
    switch (difficulty) {
      case Difficulty.easy:
        return const Icon(
          Icons.circle,
          size: 14,
          color: Colors.green,
        );

      case Difficulty.medium:
        return const Icon(
          Icons.change_history,
          size: 16,
          color: Colors.orange,
        );

      case Difficulty.hard:
        return const Icon(
          Icons.crop_square,
          size: 16,
          color: Colors.red,
        );
    }
  }
}