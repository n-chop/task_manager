import 'package:flutter/material.dart';

import '../../models/category.dart';
import '../../theme/app_colors.dart';
import 'tag_chip.dart';

class CategoryChip extends StatelessWidget {
  final Category category;

  const CategoryChip({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return TagChip(
      text: category.label,
      backgroundColor: AppColors.primaryLight,
      textColor: AppColors.primary,
      icon: category.icon,
    );
  }
}