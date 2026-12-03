import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import '../repositories/task_repository.dart';
import '../widgets/home/greeting_section.dart';
import '../widgets/home/mascot_image.dart';
import '../widgets/home/progress_section.dart';
import '../widgets/home/task_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final ConfettiController _confettiController;

  bool _alreadyCelebrated = false;

  @override
  void initState() {
    super.initState();

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );

    TaskRepository.instance.addListener(_checkProgress);
  }

  void _checkProgress() {
    final repository = TaskRepository.instance;

    if (repository.totalTasks == 0) {
      _alreadyCelebrated = false;
      return;
    }

    if (repository.completedTasks == repository.totalTasks) {
      if (!_alreadyCelebrated) {
        _alreadyCelebrated = true;
        _confettiController.play();
      }
    } else {
      _alreadyCelebrated = false;
    }
  }

  @override
  void dispose() {
    TaskRepository.instance.removeListener(_checkProgress);
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        SafeArea(
          child: AnimatedBuilder(
            animation: TaskRepository.instance,
            builder: (context, _) {
              final todayTasks = TaskRepository.instance.todayTasks
                  .where((task) => !task.completed)
                  .toList();

              final noDeadlineTasks =
                  TaskRepository.instance.noDeadlineTasks;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const GreetingSection(),

                    const SizedBox(height: 24),

                    const MascotImage(),

                    const SizedBox(height: 32),

                    const ProgressSection(),

                    const SizedBox(height: 36),

                    TaskList(
                      title: "Today's Tasks",
                      tasks: todayTasks,
                    ),

                    if (noDeadlineTasks.isNotEmpty) ...[
                      const SizedBox(height: 36),

                      TaskList(
                        title: "Check these out 👀",
                        tasks: noDeadlineTasks,
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),

        IgnorePointer(
          child: ConfettiWidget(
            confettiController: _confettiController,
            blastDirection: pi / 2,
            emissionFrequency: 0.05,
            numberOfParticles: 25,
            maxBlastForce: 18,
            minBlastForce: 8,
            gravity: 0.25,
            shouldLoop: false,
          ),
        ),
      ],
    );
  }
}