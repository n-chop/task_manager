import 'package:flutter/material.dart';

import '../models/item_type.dart';
import '../models/task.dart';
import '../services/task_service.dart';
import '../widgets/task_details/info_row.dart';
import 'add_task_screen.dart';
import '../repositories/group_repository.dart';
import '../repositories/task_repository.dart';

class TaskDetailsScreen extends StatelessWidget {
  final Task task;

  const TaskDetailsScreen({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    final isIdea = task.type == ItemType.idea;

    final group = task.groupId == null
    ? null
    : GroupRepository.instance.getById(task.groupId!);

    final nextOccurrence =
    TaskRepository.instance.nextOccurrence(task);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isIdea ? "Idea Details" : "Task Details",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                Chip(
                  label: Text(task.typeText),
                ),
                Chip(
                  label: Text(task.categoryText),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Divider(),

            if (task.description != null &&
                task.description!.isNotEmpty) ...[
              Text(
                "Description",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Text(task.description!),
              const SizedBox(height: 25),
              const Divider(),
            ],

            if (!isIdea) ...[
              InfoRow(
                icon: Icons.calendar_today,
                title: "Date",
                value: task.date == null
                    ? "Not selected"
                    : "${task.date!.day}.${task.date!.month}.${task.date!.year}",
              ),

              InfoRow(
                icon: Icons.access_time,
                title: "Start time",
                value: task.startTime == null
                    ? "Not selected"
                    : "${task.startTime!.hour.toString().padLeft(2, '0')}:${task.startTime!.minute.toString().padLeft(2, '0')}",
              ),

              InfoRow(
                icon: Icons.timer_outlined,
                title: "Estimated duration",
                value: task.formattedDuration,
              ),

              InfoRow(
                icon: Icons.trending_up,
                title: "Difficulty",
                value: task.difficultyText,
              ),

              InfoRow(
                icon: Icons.flag_outlined,
                title: "Priority",
                value: task.priorityText,
              ),

              InfoRow(
                icon: Icons.check_circle_outline,
                title: "Completed",
                value: task.completed ? "Yes" : "No",
              ),

              InfoRow(
                icon: Icons.local_fire_department,
                title: "Procrastination streak",
                value: "${task.procrastinationStreak ?? 0}",
              ),

              InfoRow(
                icon: Icons.repeat,
                title: "Next occurrence",
                value: task.repeat.name == "none"
                    ? "Never"
                    : nextOccurrence == null
                        ? "-"
                        : "${nextOccurrence.day}.${nextOccurrence.month}.${nextOccurrence.year}",
              ),
            ],

            InfoRow(
  icon: group?.icon ?? Icons.folder_off_outlined,
  title: "Group",
  value: group?.name ?? "No Group",
),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddTaskScreen(
                        task: task,
                        
                      ),
                    ),
                  );

                  if (!context.mounted) return;

                  Navigator.pop(context);
                },
                icon: const Icon(Icons.edit),
                label: Text(
                  isIdea ? "Edit Idea" : "Edit Task",
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text(
                          isIdea
                              ? "Delete idea?"
                              : "Delete task?",
                        ),
                        content: const Text(
                          "This action cannot be undone.",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context, false);
                            },
                            child: const Text("Cancel"),
                          ),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            onPressed: () {
                              Navigator.pop(context, true);
                            },
                            child: const Text("Delete"),
                          ),
                        ],
                      );
                    },
                  );

                  if (confirmed == true) {
                    await TaskService.instance.deleteTask(task.id);

                    if (!context.mounted) return;

                    Navigator.pop(context);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isIdea
                              ? "Idea deleted"
                              : "Task deleted",
                        ),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.delete_outline),
                label: Text(
                  isIdea
                      ? "Delete Idea"
                      : "Delete Task",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}