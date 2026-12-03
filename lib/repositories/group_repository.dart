import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/group.dart';
import '../models/task.dart';
import 'task_repository.dart';

class GroupRepository extends ChangeNotifier {
  GroupRepository._();

  static final GroupRepository instance = GroupRepository._();

  final Box<Group> _box = Hive.box<Group>('groups');

  List<Group> get groups =>
      _box.values.toList()
        ..sort((a, b) => a.name.compareTo(b.name));

  Future<void> initialize() async {
  if (_box.isNotEmpty) return;

  await addGroup(
    Group(
      id: "no_group",
      name: "No Group",
      iconCodePoint: Icons.folder_off_rounded.codePoint,
      colorValue: Colors.grey.toARGB32(),
      createdAt: DateTime.now(),
    ),
  );

  await addGroup(
    Group(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: "Home",
      iconCodePoint: Icons.home_rounded.codePoint,
      colorValue: Colors.blue.toARGB32(),
      createdAt: DateTime.now(),
    ),
  );
}

  Future<void> addGroup(Group group) async {
    await _box.put(group.id, group);
    notifyListeners();
  }

  Future<void> updateGroup(Group group) async {
    await _box.put(group.id, group);
    notifyListeners();
  }

  Future<void> deleteGroup(String id) async {
  final taskBox = Hive.box<Task>('tasks');

  final tasks = taskBox.values
      .where((task) => task.groupId == id)
      .toList();

  for (final task in tasks) {
    await taskBox.put(
      task.id,
      task.copyWith(
        groupId: null,
        updatedAt: DateTime.now(),
      ),
    );
  }

  await _box.delete(id);

  TaskRepository.instance.notifyListeners();
  notifyListeners();
}

  Group? getById(String id) {
    return _box.get(id);
  }

  Group? getByName(String name) {
    try {
      return groups.firstWhere(
        (group) =>
            group.name.toLowerCase() ==
            name.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }
}