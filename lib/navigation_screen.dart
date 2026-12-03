import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/add_task_screen.dart';

import 'theme/app_colors.dart';

import 'widgets/bottom_navigation.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    TasksScreen(),
    CalendarScreen(),
    StatisticsScreen(),
    SettingsScreen(),
  ];

  void _showCreateMenu() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "What would you like to create?",
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 20),

                ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.check_circle_outline),
                  ),
                  title: const Text("Task"),
                  subtitle: const Text(
                    "Something you want to complete",
                  ),
                  onTap: () {
                    Navigator.pop(context);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddTaskScreen(
                          initialType: "Task",
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 10),

                ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.lightbulb_outline),
                  ),
                  title: const Text("Idea"),
                  subtitle: const Text(
                    "Save it for later",
                  ),
                  onTap: () {
                    Navigator.pop(context);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddTaskScreen(
                          initialType: "Idea",
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

floatingActionButton: FloatingActionButton(
  backgroundColor: AppColors.primary,
  foregroundColor: Colors.white,
  elevation: 6,
  shape: const CircleBorder(),
  onPressed: _showCreateMenu,
  child: const Icon(
    Icons.add,
    size: 34,
  ),
),

floatingActionButtonLocation:
    FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: BottomNavigation(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}