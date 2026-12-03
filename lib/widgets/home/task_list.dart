import 'package:flutter/material.dart';

import '../../models/task.dart';
import '../../repositories/task_repository.dart';
import '../../screens/task_details_screen.dart';
import '../tasks/task_tile.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;
  final String title;

  const TaskList({
    super.key,
    required this.tasks,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
        ),

        const SizedBox(height: 16),

        ...tasks.map(
          (task) => AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: task.completed
                ? const SizedBox.shrink()
                : TaskTile(
                    key: ValueKey(task.id),
                    task: task,
                    onChanged: (_) {
                      TaskRepository.instance.toggleCompleted(task.id);
                    },
                    onInfoPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TaskDetailsScreen(
                            task: task,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}