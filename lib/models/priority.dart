import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'priority.g.dart';

@HiveType(typeId: 3)
enum Priority {
  @HiveField(0)
  low(
    label: "Low",
    color: Color(0xFF66BB6A),
    icon: Icons.keyboard_arrow_down,
  ),

  @HiveField(1)
  medium(
    label: "Medium",
    color: Color(0xFFFFA726),
    icon: Icons.remove,
  ),

  @HiveField(2)
  high(
    label: "High",
    color: Color(0xFFEF5350),
    icon: Icons.keyboard_arrow_up,
  );

  final String label;
  final Color color;
  final IconData icon;

  const Priority({
    required this.label,
    required this.color,
    required this.icon,
  });
}