import 'package:flutter/material.dart';

import '../../models/task_sort.dart';
import '../../repositories/task_repository.dart';
import '../../theme/app_colors.dart';

class SortingBar extends StatelessWidget {
  const SortingBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: TaskRepository.instance,
      builder: (context, _) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<TaskSort>(
              value: TaskRepository.instance.taskSort,
              isExpanded: true,
              borderRadius: BorderRadius.circular(14),
              icon: const Icon(Icons.keyboard_arrow_down),
              onChanged: (sort) {
                if (sort != null) {
                  TaskRepository.instance.setTaskSort(sort);
                }
              },
              items: const [
                DropdownMenuItem(
                  value: TaskSort.date,
                  child: Text("Date"),
                ),
                DropdownMenuItem(
                  value: TaskSort.priority,
                  child: Text("Priority"),
                ),
                DropdownMenuItem(
                  value: TaskSort.difficulty,
                  child: Text("Difficulty"),
                ),
                DropdownMenuItem(
                  value: TaskSort.category,
                  child: Text("Category"),
                ),
                DropdownMenuItem(
                  value: TaskSort.title,
                  child: Text("A–Z"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}