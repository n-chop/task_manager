import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/item_type.dart';
import '../models/task.dart';
import '../models/task_sort.dart';

import '../models/repeat_type.dart';

class TaskRepository extends ChangeNotifier {
  TaskRepository._();
  
  static final TaskRepository instance = TaskRepository._();

  final Box<Task> _box = Hive.box<Task>('tasks');

  // -------------------------
  // Sorting
  // -------------------------

  TaskSort _taskSort = TaskSort.date;

  TaskSort get taskSort => _taskSort;

  void setTaskSort(TaskSort sort) {
    if (_taskSort == sort) return;

    _taskSort = sort;
    notifyListeners();
  }

  // -------------------------
  // Getters
  // -------------------------

  List<Task> get _tasks => _box.values.toList();

  List<Task> get tasks => List.unmodifiable(_tasks);

  List<Task> get sortedTasks {
    final sorted = [..._tasks];

    switch (_taskSort) {
      case TaskSort.date:
        sorted.sort((a, b) {
          final aDate = a.date ?? DateTime(9999);
          final bDate = b.date ?? DateTime(9999);
          return aDate.compareTo(bDate);
        });
        break;

      case TaskSort.priority:
        sorted.sort(
          (a, b) =>
              b.priority.index.compareTo(a.priority.index),
        );
        break;

      case TaskSort.difficulty:
        sorted.sort(
          (a, b) =>
              b.difficulty.index.compareTo(a.difficulty.index),
        );
        break;

      case TaskSort.category:
        sorted.sort(
          (a, b) => a.category.label.compareTo(
            b.category.label,
          ),
        );
        break;

      case TaskSort.title:
        sorted.sort(
          (a, b) => a.title.toLowerCase().compareTo(
            b.title.toLowerCase(),
          ),
        );
        break;
      case TaskSort.created:
  sorted.sort(
    (a, b) => b.createdAt.compareTo(a.createdAt),
  );
  break;
    }

    return sorted;
  }

  List<Task> get todayTasks {
    final now = DateTime.now();

    return _tasks.where((task) {
      if (task.type != ItemType.task) return false;

      if (task.date == null) return false;

      return task.date!.year == now.year &&
          task.date!.month == now.month &&
          task.date!.day == now.day;
    }).toList();
  }

List<Task> get noDeadlineTasks {
  return _tasks.where((task) {
    return task.type == ItemType.task &&
        !task.completed &&
        task.date == null;
  }).toList();
}

  List<Task> get ideas =>
      _tasks.where((task) => task.type == ItemType.idea).toList();

  int get totalTasks => todayTasks.length;

  int get completedTasks =>
      todayTasks.where((task) => task.completed).length;

  int get pendingTasks => totalTasks - completedTasks;

  double get progress {
    if (totalTasks == 0) return 0;
    return completedTasks / totalTasks;
  }

  DateTime? _nextOccurrence(Task task) {
  if (task.date == null) return null;

  switch (task.repeat) {
    case RepeatType.none:
      return null;

    case RepeatType.daily:
      return task.date!.add(
        Duration(days: task.repeatInterval),
      );

    case RepeatType.weekly:
      return task.date!.add(
        Duration(days: 7 * task.repeatInterval),
      );

    case RepeatType.monthly:
      return DateTime(
        task.date!.year,
        task.date!.month + task.repeatInterval,
        task.date!.day,
      );

    case RepeatType.yearly:
      return DateTime(
        task.date!.year + task.repeatInterval,
        task.date!.month,
        task.date!.day,
      );

case RepeatType.custom:
  return task.date!.add(
    Duration(days: task.repeatInterval),
  );
  }
}

DateTime? _nextValidOccurrence(Task task) {
  DateTime? next = task.date;

  if (next == null) return null;

  final today = DateTime.now();

  final todayOnly = DateTime(
    today.year,
    today.month,
    today.day,
  );

  while (next!.isBefore(todayOnly)) {
    final updatedTask = task.copyWith(date: next);

    next = _nextOccurrence(updatedTask);

    if (next == null) return null;
  }

  return next;
}

DateTime? nextOccurrence(Task task) {
  return _nextValidOccurrence(task);
}

  // -------------------------
  // CRUD
  // -------------------------

  Future<void> addTask(Task task) async {
    await _box.put(task.id, task);
    notifyListeners();
  }

  Future<void> deleteTask(String id) async {
    await _box.delete(id);
    notifyListeners();
  }

  Future<void> updateTask(Task updatedTask) async {
    await _box.put(updatedTask.id, updatedTask);
    notifyListeners();
  }

Future<void> toggleCompleted(String id) async {
  final task = _box.get(id);

  if (task == null) return;

  final newCompleted = !task.completed;

  await _box.put(
    id,
    task.copyWith(
      completed: newCompleted,
      updatedAt: DateTime.now(),
    ),
  );

  // If the task has just been completed and repeats,
  // create the next occurrence.
  if (newCompleted && task.repeat != RepeatType.none) {
    final nextDate = _nextOccurrence(task);

    if (nextDate != null) {
      final newTask = task.copyWith(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        completed: false,
        date: nextDate,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        procrastinationStreak: 0,
      );

      await _box.put(newTask.id, newTask);
    }
  }

  notifyListeners();

}

  Task? getById(String id) {
    return _box.get(id);
  }

Future<void> moveOverdueTasksToToday() async {
  final today = DateTime.now();

  final todayOnly = DateTime(
    today.year,
    today.month,
    today.day,
  );

  for (final task in _tasks) {
    if (task.type != ItemType.task) continue;

    if (task.completed) continue;

    if (task.date == null) continue;

    final taskDate = DateTime(
      task.date!.year,
      task.date!.month,
      task.date!.day,
    );

    // Recurring task
    if (task.repeat != RepeatType.none) {
      final next = _nextValidOccurrence(task);

      if (next != null && next != task.date) {
        await _box.put(
          task.id,
          task.copyWith(
            date: next,
            updatedAt: DateTime.now(),
          ),
        );
      }

      continue;
    }

    // Normal task
    if (taskDate.isBefore(todayOnly)) {
      await _box.put(
        task.id,
        task.copyWith(
          date: todayOnly,
          procrastinationStreak:
              (task.procrastinationStreak ?? 0) + 1,
          updatedAt: DateTime.now(),
        ),
      );
    }
  }

  notifyListeners();
}
}