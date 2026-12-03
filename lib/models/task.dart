import 'package:hive/hive.dart';

import 'category.dart';
import 'difficulty.dart';
import 'item_type.dart';
import 'priority.dart';
import 'repeat_type.dart';

import '../repositories/group_repository.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String? description;

  @HiveField(3)
  final ItemType type;

  @HiveField(4)
  final Category category;

  @HiveField(5)
  final String? groupId;

  @HiveField(6)
  final Difficulty difficulty;

  @HiveField(7)
  final Priority priority;

  @HiveField(8)
  final DateTime? date;

  @HiveField(9)
  final DateTime? startTime;

  @HiveField(10)
  final int estimatedDurationMinutes;

  @HiveField(11)
  final bool completed;

  @HiveField(12)
  final DateTime createdAt;

  @HiveField(13)
  final DateTime updatedAt;

  @HiveField(14)
  final int? procrastinationStreak;

  @HiveField(15)
  final RepeatType repeat;

  @HiveField(16)
  final int repeatInterval;

  @HiveField(17)
  final List<int>? repeatWeekdays;

const Task({
  required this.id,
  required this.title,
  this.description,
  required this.type,
  required this.category,
  this.groupId,
  required this.difficulty,
  required this.priority,
  this.date,
  this.startTime,
  required this.estimatedDurationMinutes,
  required this.completed,
  required this.createdAt,
  required this.updatedAt,
  this.procrastinationStreak = 0,
  this.repeat = RepeatType.none,
  this.repeatInterval = 1,
  this.repeatWeekdays,
});

  Task copyWith({
    String? id,
    String? title,
    String? description,
    ItemType? type,
    Category? category,
    String? groupId,
    Difficulty? difficulty,
    Priority? priority,
    DateTime? date,
    DateTime? startTime,
    int? estimatedDurationMinutes,
    bool? completed,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? procrastinationStreak,
    RepeatType? repeat,
    int? repeatInterval,
    List<int>? repeatWeekdays,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      category: category ?? this.category,
      groupId: groupId ?? this.groupId,
      difficulty: difficulty ?? this.difficulty,
      priority: priority ?? this.priority,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      estimatedDurationMinutes:
          estimatedDurationMinutes ?? this.estimatedDurationMinutes,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      procrastinationStreak:
      procrastinationStreak ?? this.procrastinationStreak ?? 0,
      repeat: repeat ?? this.repeat,
      repeatInterval: repeatInterval ?? this.repeatInterval,
      repeatWeekdays: repeatWeekdays ?? this.repeatWeekdays,
    );
  }

  // Helper if other parts of the app still expect a Duration
  Duration get estimatedDuration =>
      Duration(minutes: estimatedDurationMinutes);

  // ---------------------------
  // DISPLAY HELPERS
  // ---------------------------

  String get formattedDuration {
    final minutes = estimatedDurationMinutes;

    if (minutes < 60) {
      return "${minutes}m";
    }

    if (minutes % 60 == 0) {
      return "${minutes ~/ 60}h";
    }

    return "${minutes ~/ 60}h ${minutes % 60}m";
  }

  String get difficultyText {
    switch (difficulty) {
      case Difficulty.easy:
        return "Easy";
      case Difficulty.medium:
        return "Medium";
      case Difficulty.hard:
        return "Hard";
    }
  }

  String get priorityText {
    switch (priority) {
      case Priority.low:
        return "Low";
      case Priority.medium:
        return "Medium";
      case Priority.high:
        return "High";
    }
  }

  String get groupName {
  if (groupId == null) {
    return "No group";
  }

  try {
    return GroupRepository.instance
            .getById(groupId!)
            ?.name ??
        "No group";
  } catch (_) {
    return "No group";
  }
}

  String get categoryText {
  switch (category) {
    case Category.household:
      return "Household";

    case Category.university:
      return "University";

    case Category.work:
      return "Work";

    case Category.health:
      return "Health";

    case Category.hobbies:
      return "Hobbies";

    case Category.shopping:
      return "Shopping";
  }
}

  String get typeText {
    switch (type) {
      case ItemType.task:
        return "Task";
      case ItemType.idea:
        return "Idea";
    }
  }

  String get repeatText {
  switch (repeat) {
    case RepeatType.none:
      return "Doesn't repeat";

    case RepeatType.daily:
      return "Every day";

    case RepeatType.weekly:
      return "Every week";

    case RepeatType.monthly:
      return "Every month";

    case RepeatType.yearly:
      return "Every year";

    case RepeatType.custom:
    return "Custom";
  }
}
}