import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 1)
enum Category {
  @HiveField(0)
  household("Household", Icons.home_rounded),

  @HiveField(1)
  university("University", Icons.school_rounded),

  @HiveField(2)
  work("Work", Icons.work_rounded),

  @HiveField(3)
  health("Health", Icons.favorite_rounded),

  @HiveField(4)
  hobbies("Hobbies", Icons.sports_esports_rounded),

  @HiveField(5)
  shopping("Shopping", Icons.shopping_cart_rounded);

  final String label;
  final IconData icon;

  const Category(this.label, this.icon);
}