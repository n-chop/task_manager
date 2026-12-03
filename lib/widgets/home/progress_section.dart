import 'package:flutter/material.dart';

import '../../repositories/task_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_radius.dart';
import '../../theme/app_shadows.dart';
import '../../theme/app_spacing.dart';

class ProgressSection extends StatelessWidget {
  const ProgressSection({super.key});

  String _message(double progress) {
    if (progress == 0) {
      return "🌱 Let's get started!";
    }

    if (progress < 0.25) {
      return "🚀 Nice start!";
    }

    if (progress < 0.5) {
      return "💪 You're building momentum.";
    }

    if (progress < 0.75) {
      return "🔥 Keep going!";
    }

    if (progress < 1) {
      return "⚡ Almost there!";
    }

    return "🏆 Incredible work!";
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: TaskRepository.instance,
      builder: (context, child) {
        final repository = TaskRepository.instance;

        final progress = repository.progress;
        final percentage = (progress * 100).round();

        return Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.large,
            border: Border.all(
              color: AppColors.border,
            ),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Today's Progress",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),

                  const Spacer(),

                  Text(
                    "$percentage%",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 500),
                  builder: (context, value, _) {
                    return LinearProgressIndicator(
                      value: value,
                      minHeight: 12,
                      backgroundColor: AppColors.primaryLight,
                      valueColor: const AlwaysStoppedAnimation(
                        AppColors.primary,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.success,
                    size: 18,
                  ),

                  const SizedBox(width: 8),

                  Text(
                    "${repository.completedTasks} of ${repository.totalTasks} tasks completed",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                _message(progress),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}