import 'package:flutter/material.dart';

import '../services/task_service.dart';
import '../widgets/common/app_text_field.dart';
import '../widgets/common/selectable_tile.dart';
import '../widgets/common/selection_tile.dart';
import '../models/task.dart';
import '../repositories/group_repository.dart';
import '../models/repeat_type.dart';
import '../widgets/common/repeat_bottom_sheet.dart';

class AddTaskScreen extends StatefulWidget {
  final String initialType;
  final String? initialGroup;
  final Task? task;

  const AddTaskScreen({
    super.key,
    this.initialType = "Task",
    this.initialGroup,
    this.task,
  });

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}


class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  late final String type;

  String category = "Household";
  String? groupId;
  String difficulty = "Medium";
  String priority = "High";
  String duration = "45 min";

  RepeatType repeat = RepeatType.none;

  int repeatInterval = 1;

  List<int> repeatWeekdays = [];

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

@override
void initState() {
  super.initState();

  type = widget.task?.type.name.capitalize() ?? widget.initialType;

  groupId = widget.initialGroup;

  if (widget.task != null) {
    final task = widget.task!;

    titleController.text = task.title;
    descriptionController.text = task.description ?? "";

    category = task.category.name.capitalize();
    groupId = task.groupId;
    difficulty = task.difficulty.name.capitalize();
    priority = task.priority.name.capitalize();

    repeat = task.repeat;
    repeatInterval = task.repeatInterval;
    repeatWeekdays = List.from(task.repeatWeekdays ?? []);

    selectedDate = task.date;

    if (task.startTime != null) {
      selectedTime = TimeOfDay.fromDateTime(task.startTime!);
    }

    duration =
        "${task.estimatedDuration.inMinutes} min";
  }

  titleController.addListener(() {
    setState(() {});
  });
}

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

String get _repeatText {
  switch (repeat) {
    case RepeatType.none:
      return "Never";

    case RepeatType.daily:
      return repeatInterval == 1
          ? "Every day"
          : "Every $repeatInterval days";

    case RepeatType.weekly:
      return repeatInterval == 1
          ? "Every week"
          : "Every $repeatInterval weeks";

    case RepeatType.monthly:
      return repeatInterval == 1
          ? "Every month"
          : "Every $repeatInterval months";

    case RepeatType.yearly:
      return repeatInterval == 1
          ? "Every year"
          : "Every $repeatInterval years";

    case RepeatType.custom:
      if (repeatWeekdays.isEmpty) {
        return "Custom";
      }

      const names = [
        "Mon",
        "Tue",
        "Wed",
        "Thu",
        "Fri",
        "Sat",
        "Sun",
      ];

      return repeatWeekdays
          .map((e) => names[e - 1])
          .join(", ");
  }
}

 Future<void> _saveTask() async {
  if (!_formKey.currentState!.validate()) return;

  if (widget.task == null) {
    await TaskService.instance.createTask(
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      type: type,
      category: category,
      groupId: groupId,
      difficulty: difficulty,
      priority: priority,

      date: selectedDate,
      startTime: selectedTime == null
          ? null
          : DateTime(
              (selectedDate ?? DateTime.now()).year,
              (selectedDate ?? DateTime.now()).month,
              (selectedDate ?? DateTime.now()).day,
              selectedTime!.hour,
              selectedTime!.minute,
            ),
      duration: duration,
      repeat: repeat,
      repeatInterval: repeatInterval,
      repeatWeekdays: repeatWeekdays,
    );
  } else {
    await TaskService.instance.updateTask(
      widget.task!.copyWith(
        title: titleController.text.trim(),
        description: descriptionController.text.trim().isEmpty
            ? null
            : descriptionController.text.trim(),
        category: TaskService.instance.parseCategory(category),
        difficulty: TaskService.instance.parseDifficulty(difficulty),
        priority: TaskService.instance.parsePriority(priority),
        groupId: groupId,
        repeat: repeat,
        repeatInterval: repeatInterval,
        repeatWeekdays: repeatWeekdays,
        date: selectedDate,
        startTime: selectedTime == null
            ? null
            : DateTime(
                (selectedDate ?? DateTime.now()).year,
                (selectedDate ?? DateTime.now()).month,
                (selectedDate ?? DateTime.now()).day,
                selectedTime!.hour,
                selectedTime!.minute,
              ),
estimatedDurationMinutes:
    TaskService.instance
        .parseDuration(duration)
        .inMinutes,
        updatedAt: DateTime.now(),
      ),
    );
  }

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        widget.task == null
            ? (type == "Task"
                ? "Task created!"
                : "Idea saved!")
            : "Changes saved!",
      ),
      behavior: SnackBarBehavior.floating,
    ),
  );

  Navigator.pop(context);
}

Future<void> _showRepeatSheet() async {
  final result = await showModalBottomSheet<RepeatResult>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => RepeatBottomSheet(
      repeat: repeat,
      interval: repeatInterval,
      weekdays: repeatWeekdays,
    ),
  );

  if (result == null) return;

  setState(() {
    repeat = result.repeat;
    repeatInterval = result.interval;
    repeatWeekdays = result.weekdays;
  });
}

  Widget _sectionSpacing() => const SizedBox(height: 14);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
  widget.task == null
      ? (type == "Task"
            ? "Create Task"
            : "Create Idea")
      : "Edit $type",
),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              AppTextField(
                label: "Title",
                controller: titleController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Title is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              AppTextField(
                label: "Description",
                controller: descriptionController,
                maxLines: 4,
              ),

              const SizedBox(height: 28),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      type == "Task"
                          ? Icons.check_circle_outline
                          : Icons.lightbulb_outline,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(type),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SelectableTile(
                title: "Category",
                value: category,
                icon: Icons.category_outlined,
                options: const [
                  "Household",
                  "University",
                  "Work",
                  "Health",
                  "Hobbies",
                  "Shopping",
                ],
                onChanged: (value) => setState(() => category = value),
              ),

              _sectionSpacing(),

              AnimatedBuilder(
  animation: GroupRepository.instance,
  builder: (context, _) {
    final groups = GroupRepository.instance.groups;

    for (final group in groups) {
  debugPrint(group.name);
}

    final options = [
  "No Group",
  ...groups
      .where((g) => g.name != "No Group")
      .map((g) => g.name),
];

debugPrint(options.toString());

    String selectedName = "No Group";
    IconData selectedIcon = Icons.folder_off_outlined;

    if (groupId != null) {
      final group = GroupRepository.instance.getById(groupId!);

      if (group != null) {
        selectedName = group.name;
        selectedIcon = group.icon;
      }
    }

    return SelectableTile(
      title: "Group",
      value: selectedName,
      icon: selectedIcon,
      options: options,
      onChanged: (value) {
        setState(() {
          if (value == "No Group") {
            groupId = null;
          } else {
            groupId =
                GroupRepository.instance.getByName(value)?.id;
          }
        });
      },
    );
  },
),

              _sectionSpacing(),

              SelectableTile(
                title: "Difficulty",
                value: difficulty,
                icon: Icons.change_history,
                options: const [
                  "Easy",
                  "Medium",
                  "Hard",
                ],
                onChanged: (value) => setState(() => difficulty = value),
              ),

              if (type == "Task") ...[
                _sectionSpacing(),

                SelectableTile(
                  title: "Priority",
                  value: priority,
                  icon: Icons.flag_outlined,
                  options: const [
                    "Low",
                    "Medium",
                    "High",
                  ],
                  onChanged: (value) => setState(() => priority = value),
                ),

                _sectionSpacing(),

                SelectionTile(
                  title: "Date",
                  value: selectedDate == null
                      ? "Not selected"
                      : "${selectedDate!.day}.${selectedDate!.month}.${selectedDate!.year}",
                  icon: Icons.calendar_today_outlined,
                  onTap: _pickDate,
                ),

                _sectionSpacing(),

                SelectionTile(
                  title: "Time",
                  value: selectedTime == null
                      ? "Not selected"
                      : selectedTime!.format(context),
                  icon: Icons.schedule_outlined,
                  onTap: _pickTime,
                ),

                _sectionSpacing(),

                SelectableTile(
                  title: "Duration",
                  value: duration,
                  icon: Icons.timelapse_outlined,
                  options: const [
                    "10 min",
                    "15 min",
                    "20 min",
                    "30 min",
                    "45 min",
                    "1 hour",
                    "2 hours",
                    "3+ hours",
                  ],
                  onChanged: (value) => setState(() => duration = value),
                ),

                _sectionSpacing(),

                SelectionTile(
                  title: "Repeat",
                  value: _repeatText,
                  icon: Icons.repeat,
                  onTap: _showRepeatSheet,
                ),

                
              ],


              const SizedBox(height: 36),

              FilledButton.icon(
                icon: const Icon(Icons.check),
                label: Text(
  widget.task == null
      ? (type == "Task"
            ? "Create Task"
            : "Create Idea")
      : "Save Changes",
),
                onPressed: titleController.text.trim().isEmpty
                    ? null
                    : _saveTask,
              ),

              const SizedBox(height: 30),
            ],
            
          ),
        ),
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}