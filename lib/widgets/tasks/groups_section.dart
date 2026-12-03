import 'package:flutter/material.dart';

import '../../repositories/group_repository.dart';
import '../../repositories/task_repository.dart';
import '../../screens/group_details_screen.dart';
import '../../models/item_type.dart';
import 'group_card.dart';

class GroupsSection extends StatelessWidget {
  const GroupsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        TaskRepository.instance,
        GroupRepository.instance,
      ]),
      builder: (context, _) {
        final groups = GroupRepository.instance.groups;
        final tasks = TaskRepository.instance.tasks;

        if (groups.isEmpty) {
          return const SizedBox(
            height: 90,
            child: Center(
              child: Text("No groups yet"),
            ),
          );
        }

        return SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(right: 8),
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemCount: groups.length,
            itemBuilder: (context, index) {
              final group = groups[index];

              final taskCount = tasks.where((task) {
  return task.groupId == group.id &&
         task.type == ItemType.task &&
         !task.completed;
}).length;

              return GroupCard(
                title: group.name,
                taskCount: taskCount,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => GroupDetailsScreen(
                        group: group,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}