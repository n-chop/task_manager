import 'package:flutter/material.dart';

import '../../models/task.dart';
import 'task_tile.dart';
import '../../repositories/task_repository.dart';
import '../../screens/task_details_screen.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;

  const TaskList({
    super.key,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(
        child: Text(
          "No tasks yet 👀",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: tasks.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final task = tasks[index];

        return TaskTile(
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
        );
      },
    );
  }
}