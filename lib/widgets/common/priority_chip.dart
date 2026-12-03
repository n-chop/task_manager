import 'package:flutter/material.dart';

import '../../models/priority.dart';
import 'tag_chip.dart';

class PriorityChip extends StatelessWidget {
  final Priority priority;

  const PriorityChip({
    super.key,
    required this.priority,
  });

  @override
  Widget build(BuildContext context) {
    return TagChip(
      text: priority.label,
      backgroundColor: priority.color.withValues(alpha: 0.15),
      textColor: priority.color,
      icon: priority.icon,
    );
  }
}