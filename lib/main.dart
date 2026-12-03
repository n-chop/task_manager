import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';

import 'repositories/group_repository.dart';
import 'repositories/task_repository.dart';

import 'models/task.dart';
import 'models/group.dart';

import 'models/category.dart';
import 'models/difficulty.dart';
import 'models/priority.dart';
import 'models/item_type.dart';
import 'models/repeat_type.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(GroupAdapter());

  Hive.registerAdapter(CategoryAdapter());
  Hive.registerAdapter(DifficultyAdapter());
  Hive.registerAdapter(PriorityAdapter());
  Hive.registerAdapter(ItemTypeAdapter());
  Hive.registerAdapter(RepeatTypeAdapter());

  // Open boxes
await Hive.openBox<Task>('tasks');
await Hive.openBox<Group>('groups');

await GroupRepository.instance.initialize();

await TaskRepository.instance.moveOverdueTasksToToday();

runApp(const TaskManagerApp());
}