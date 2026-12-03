import 'package:flutter/material.dart';

import '../../models/difficulty.dart';
import 'tag_chip.dart';

class DifficultyChip extends StatelessWidget {
  final Difficulty difficulty;

  const DifficultyChip({
    super.key,
    required this.difficulty,
  });

  @override
  Widget build(BuildContext context) {
    return TagChip(
      text: difficulty.label,
      backgroundColor: difficulty.color.withValues(alpha: 0.15),
      textColor: difficulty.color,
      icon: difficulty.icon,
    );
  }
}