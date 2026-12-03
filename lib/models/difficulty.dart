import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'difficulty.g.dart';

@HiveType(typeId: 2)
enum Difficulty {
  @HiveField(0)
  easy(
    label: "Easy",
    color: Color(0xFF4CAF50),
    icon: Icons.circle,
  ),

  @HiveField(1)
  medium(
    label: "Medium",
    color: Color(0xFFFF9800),
    icon: Icons.change_history,
  ),

  @HiveField(2)
  hard(
    label: "Hard",
    color: Color(0xFFE53935),
    icon: Icons.square,
  );

  final String label;
  final Color color;
  final IconData icon;

  const Difficulty({
    required this.label,
    required this.color,
    required this.icon,
  });
}