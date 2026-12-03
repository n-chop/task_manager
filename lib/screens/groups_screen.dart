import 'package:flutter/material.dart';

import '../repositories/group_repository.dart';
import 'group_details_screen.dart';
import 'new_group_screen.dart';

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: GroupRepository.instance,
      builder: (context, _) {
        final groups = GroupRepository.instance.groups;

        return Scaffold(
          appBar: AppBar(
            title: const Text("Groups"),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const NewGroupScreen(),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
          body: groups.isEmpty
              ? const Center(
                  child: Text("No groups yet"),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: groups.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final group = groups[index];

                    return InkWell(
                      borderRadius: BorderRadius.circular(20),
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
                      child: Container(
                        decoration: BoxDecoration(
                          color: group.color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: group.color,
                          ),
                        ),
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Icon(
                              group.icon,
                              color: group.color,
                              size: 34,
                            ),

                            const Spacer(),

                            Text(
                              group.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium,
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Open",
                              style: TextStyle(
                                color: group.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}