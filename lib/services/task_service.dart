import 'package:task_manager/models/repeat_type.dart';

import '../models/category.dart';
import '../models/difficulty.dart';
import '../models/item_type.dart';
import '../models/priority.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';

class TaskService {
  TaskService._();

  static final TaskService instance = TaskService._();

  Future<void> createTask({
    required String title,
    required String description,
    required String type,
    required String category,
    required String? groupId,
    required String difficulty,
    required String priority,
    required DateTime? date,
    required DateTime? startTime,
    required String duration, required int repeatInterval, required RepeatType repeat, required List<int> repeatWeekdays,
  }) async {

final task = Task(
  id: DateTime.now().millisecondsSinceEpoch.toString(),

  title: title.trim(),

  description: description.trim().isEmpty
      ? null
      : description.trim(),

  type: parseType(type),

  category: parseCategory(category),

  groupId: groupId,

  difficulty: parseDifficulty(difficulty),

  priority: parsePriority(priority),

  date: date,

  startTime: startTime,

  estimatedDurationMinutes:
      parseDuration(duration).inMinutes,

  repeat: repeat,
  repeatInterval: repeatInterval,
  repeatWeekdays: repeatWeekdays,

  completed: false,

  createdAt: DateTime.now(),

  updatedAt: DateTime.now(),
);

    await TaskRepository.instance.addTask(task);
  }


  Future<void> deleteTask(String id) async {
    await TaskRepository.instance.deleteTask(id);
  }


  Future<void> updateTask(Task task) async {
    await TaskRepository.instance.updateTask(task);
  }


  ItemType parseType(String value) {
    switch (value) {
      case "Idea":
        return ItemType.idea;
      default:
        return ItemType.task;
    }
  }


  Category parseCategory(String value) {
    switch (value) {
  case "Household":
    return Category.household;

  case "University":
    return Category.university;

  case "Work":
    return Category.work;

  case "Health":
    return Category.health;

  case "Hobbies":
    return Category.hobbies;

  case "Shopping":
    return Category.shopping;

  default:
    return Category.household;
}
  }


  Difficulty parseDifficulty(String value) {
    switch (value) {
      case "Easy":
        return Difficulty.easy;

      case "Hard":
        return Difficulty.hard;

      default:
        return Difficulty.medium;
    }
  }


  Priority parsePriority(String value) {
    switch (value) {
      case "Low":
        return Priority.low;

      case "Medium":
        return Priority.medium;

      case "High":
        return Priority.high;

      default:
        return Priority.medium;
    }
  }


  Duration parseDuration(String value) {
    switch (value) {
      case "10 min":
        return const Duration(minutes: 10);

      case "15 min":
        return const Duration(minutes: 15);

      case "20 min":
        return const Duration(minutes: 20);

      case "30 min":
        return const Duration(minutes: 30);

      case "45 min":
        return const Duration(minutes: 45);

      case "1 hour":
        return const Duration(hours: 1);

      case "2 hours":
        return const Duration(hours: 2);

      case "3+ hours":
        return const Duration(hours: 3);

      default:
        return const Duration(minutes: 45);
    }
  }
}