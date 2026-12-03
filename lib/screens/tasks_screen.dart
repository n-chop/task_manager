import 'package:flutter/material.dart';

import '../repositories/task_repository.dart';

import '../widgets/tasks/groups_section.dart';
import '../widgets/tasks/section_header.dart';
import '../widgets/tasks/sorting_bar.dart';
import '../widgets/tasks/task_tile.dart';
import '../widgets/tasks/tasks_tabs.dart';
import '../models/item_type.dart';
import 'groups_screen.dart';

import 'task_details_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  bool showTasks = true;
  bool showCompleted = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: TaskRepository.instance,
      builder: (context, _) {
        final repository = TaskRepository.instance;

       final tasks = repository.sortedTasks.where((task) {
  if (task.type != ItemType.task) return false;

  if (!showCompleted && task.completed) {
    return false;
  }

  return true;
}).toList();

final ideas = repository.sortedTasks
    .where((task) => task.type == ItemType.idea)
    .toList();

        final currentItems = showTasks ? tasks : ideas;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TasksTabs(
                  showTasks: showTasks,
                  onChanged: (value) {
                    setState(() {
                      showTasks = value;
                    });
                  },
                ),

                const SizedBox(height: 24),

                if (showTasks) ...[
                  SectionHeader(
  title: "Groups",
  onSeeAll: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const GroupsScreen(),
      ),
    );
  },
),

                  const SizedBox(height: 14),

                  const GroupsSection(),

                  const SizedBox(height: 24),
                ],

                Row(
  children: [
    const Expanded(
      child: SortingBar(),
    ),

    const SizedBox(width: 10),

    IconButton(
      tooltip: showCompleted
          ? "Hide completed"
          : "Show completed",
      onPressed: () {
        setState(() {
          showCompleted = !showCompleted;
        });
      },
      icon: Icon(
        showCompleted
            ? Icons.visibility_outlined
            : Icons.visibility_off_outlined,
      ),
    ),
  ],
),

                const SizedBox(height: 20),

                Expanded(
                  child: currentItems.isEmpty
                      ? Center(
                          child: Text(
                            showTasks
                                ? "No tasks yet 👀"
                                : "No ideas yet 💡",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium,
                          ),
                        )
                      : ListView.separated(
                          itemCount: currentItems.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final task = currentItems[index];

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
                                    builder: (_) => TaskDetailsScreen(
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