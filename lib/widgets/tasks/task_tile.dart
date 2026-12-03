import 'package:flutter/material.dart';

import '../../models/item_type.dart';
import '../../models/task.dart';
import '../../theme/app_colors.dart';
import 'difficulty_indicator.dart';

class TaskTile extends StatefulWidget {
  final Task task;
  final VoidCallback? onInfoPressed;
  final ValueChanged<bool?>? onChanged;

  const TaskTile({
    super.key,
    required this.task,
    this.onInfoPressed,
    this.onChanged,
  });

  @override
  State<TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends State<TaskTile> {
  bool _removing = false;

  Future<void> _completeTask(bool? value) async {
    if (value != true) {
      widget.onChanged?.call(value);
      return;
    }

    setState(() {
      _removing = true;
    });

    await Future.delayed(const Duration(milliseconds: 350));

    widget.onChanged?.call(true);
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    final isIdea = task.type == ItemType.idea;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: _removing ? 0 : 1,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
        offset: _removing ? const Offset(1, 0) : Offset.zero,
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              if (!isIdea) ...[
                Checkbox(
                  value: task.completed,
                  activeColor: AppColors.primary,
                  onChanged: _completeTask,
                ),
                const SizedBox(width: 10),
              ],

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        decoration: !isIdea && task.completed
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),

                    if (!isIdea) ...[
                      const SizedBox(height: 6),

                      Row(
                        children: [
                          DifficultyIndicator(
                            difficulty: task.difficulty,
                          ),

                          const SizedBox(width: 6),

                          Text(
                            task.difficulty.name.toUpperCase(),
                            style: const TextStyle(fontSize: 13),
                          ),

                          const SizedBox(width: 18),

                          const Icon(
                            Icons.schedule,
                            size: 16,
                          ),

                          const SizedBox(width: 4),

                          Text(
                            task.formattedDuration,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              OutlinedButton(
                onPressed: widget.onInfoPressed,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(
                    color: AppColors.primary,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Info"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}