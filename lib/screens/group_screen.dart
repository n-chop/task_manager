import 'package:flutter/material.dart';

import '../models/task.dart';
import '../repositories/task_repository.dart';
import '../widgets/tasks/task_tile.dart';
import 'add_task_screen.dart';
import 'task_details_screen.dart';

class GroupScreen extends StatelessWidget {
  final String groupName;

  const GroupScreen({
    super.key,
    required this.groupName,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: TaskRepository.instance,
      builder: (context, _) {
        final tasks = TaskRepository.instance.tasks.where((task) {
          return task.type.name == "task" &&
              (task.groupId ?? "No group") == groupName;
        }).toList();

        final completed =
            tasks.where((task) => task.completed).length;

        final progress = tasks.isEmpty
            ? 0.0
            : completed / tasks.length;

        return Scaffold(
          appBar: AppBar(
            title: Text(groupName),
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddTaskScreen(
                    initialType: "Task",
                    initialGroup: groupName,
                  ),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),

          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                groupName,
                style:
                    Theme.of(context).textTheme.headlineMedium,
              ),

              const SizedBox(height: 8),

              Text(
                "${tasks.length} task${tasks.length == 1 ? "" : "s"}",
                style:
                    Theme.of(context).textTheme.bodyLarge,
              ),

              const SizedBox(height: 18),

              LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                borderRadius: BorderRadius.circular(12),
              ),

              const SizedBox(height: 8),

              Text(
                "$completed of ${tasks.length} completed",
              ),

              const SizedBox(height: 28),

              if (tasks.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Text("No tasks in this group"),
                  ),
                ),

              ...tasks.map(
                (Task task) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: TaskTile(
                    task: task,
                    onChanged: (_) {
                      TaskRepository.instance
                          .toggleCompleted(task.id);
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
          ),
        );
      },
    );
  }
}