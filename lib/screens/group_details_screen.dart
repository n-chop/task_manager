import 'package:flutter/material.dart';

import '../models/group.dart';
import '../models/item_type.dart';
import '../repositories/task_repository.dart';
import '../widgets/tasks/task_tile.dart';
import '../repositories/group_repository.dart';

import 'add_task_screen.dart';
import 'task_details_screen.dart';
import 'new_group_screen.dart';

class GroupDetailsScreen extends StatelessWidget {
  final Group group;

  const GroupDetailsScreen({
    super.key,
    required this.group,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: TaskRepository.instance,
      builder: (context, _) {
        final tasks = TaskRepository.instance.tasks.where((task) {
          return task.type == ItemType.task &&
    task.groupId == group.id;
        }).toList();

        final completed =
            tasks.where((task) => task.completed).length;

        return Scaffold(
          appBar: AppBar(
  title: Text(group.name),
  actions: [
  if (group.id != "no_group")
    PopupMenuButton<String>(
      onSelected: (value) async {
        switch (value) {
          case "edit":
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => NewGroupScreen(group: group),
              ),
            );
            break;

          case "delete":
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text("Delete group?"),
      content: Text(
        'Are you sure you want to delete "${group.name}"?\n\n'
        'Tasks will NOT be deleted. They will simply move to "No Group".',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Delete"),
        ),
      ],
    ),
  );

  if (confirmed != true) return;

  // Remove this group from every task
  final tasks = TaskRepository.instance.tasks
      .where((t) => t.groupId == group.id)
      .toList();

  for (final task in tasks) {
    await TaskRepository.instance.updateTask(
      task.copyWith(groupId: null),
    );
  }

  // Delete the group
  await GroupRepository.instance.deleteGroup(group.id);

  if (context.mounted) {
    Navigator.pop(context);
  }

  break;
        }
      },
      itemBuilder: (_) => const [
        PopupMenuItem(
          value: "edit",
          child: Text("Rename"),
        ),
        PopupMenuItem(
          value: "delete",
          child: Text("Delete"),
        ),
      ],
    ),
],
),

          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddTaskScreen(
                    initialType: "Task",
                    initialGroup: group.name,
                  ),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),

          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor:
                              group.color.withValues(alpha: 0.15),
                          child: Icon(
                            group.icon,
                            color: group.color,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                group.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge,
                              ),

                              const SizedBox(height: 4),

                              Text(
                                "${tasks.length} task${tasks.length == 1 ? "" : "s"}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                LinearProgressIndicator(
                  value: tasks.isEmpty
                      ? 0
                      : completed / tasks.length,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(20),
                ),

                const SizedBox(height: 8),

                Text(
                  "$completed of ${tasks.length} completed",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const SizedBox(height: 24),

                Expanded(
                  child: tasks.isEmpty
                      ? const Center(
                          child: Text(
                            "No tasks in this group yet.",
                          ),
                        )
                      : ListView.separated(
                          itemCount: tasks.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final task = tasks[index];

                            return TaskTile(
                              task: task,
                              onChanged: (_) {
                                TaskRepository.instance
                                    .toggleCompleted(task.id);
                              },
                              onInfoPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        TaskDetailsScreen(
                                      task: task,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}