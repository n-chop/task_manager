import 'package:flutter/material.dart';

import '../models/group.dart';
import '../repositories/group_repository.dart';

class NewGroupScreen extends StatefulWidget {
  final Group? group;

  const NewGroupScreen({
    super.key,
    this.group,
  });

  @override
  State<NewGroupScreen> createState() => _NewGroupScreenState();
}

class _NewGroupScreenState extends State<NewGroupScreen> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  IconData selectedIcon = Icons.folder_rounded;
  Color selectedColor = Colors.blue;

  final icons = [
    Icons.folder_rounded,
    Icons.school_rounded,
    Icons.work_rounded,
    Icons.home_rounded,
    Icons.favorite_rounded,
    Icons.code_rounded,
    Icons.book_rounded,
    Icons.fitness_center_rounded,
    Icons.shopping_bag_rounded,
    Icons.flight_rounded,
  ];

  final colors = [
    Colors.blue,
    Colors.green,
    Colors.red,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.indigo,
  ];

Future<void> _save() async {
  if (!_formKey.currentState!.validate()) return;

  final name = _controller.text.trim();

  final existing =
      GroupRepository.instance.getByName(name);

  if (existing != null &&
      existing.id != widget.group?.id) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "A group with this name already exists.",
        ),
      ),
    );
    return;
  }

  if (widget.group == null) {
    final group = Group(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),
      name: name,
      iconCodePoint: selectedIcon.codePoint,
      colorValue: selectedColor.toARGB32(),
      createdAt: DateTime.now(),
    );

    await GroupRepository.instance.addGroup(group);
  } else {
    await GroupRepository.instance.updateGroup(
      widget.group!.copyWith(
        name: name,
        iconCodePoint: selectedIcon.codePoint,
        colorValue: selectedColor.toARGB32(),
      ),
    );
  }

  if (!mounted) return;

  Navigator.pop(context);
}

@override
void initState() {
  super.initState();

  if (widget.group != null) {
    _controller.text = widget.group!.name;
    selectedIcon = widget.group!.icon;
    selectedColor = widget.group!.color;
  }
}

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildIcon(IconData icon) {
    final selected = icon == selectedIcon;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIcon = icon;
        });
      },
      child: CircleAvatar(
        radius: 24,
        backgroundColor:
            selected ? selectedColor : Colors.grey.shade200,
        child: Icon(
          icon,
          color: selected ? Colors.white : Colors.black54,
        ),
      ),
    );
  }

  Widget buildColor(Color color) {
    final selected = color == selectedColor;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = color;
        });
      },
      child: CircleAvatar(
        radius: 18,
        backgroundColor: color,
        child: selected
            ? const Icon(
                Icons.check,
                color: Colors.white,
                size: 18,
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
  widget.group == null
      ? "New Group"
      : "Edit Group",
),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              TextFormField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: "Group name",
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter a name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 28),

              Text(
                "Choose an icon",
                style: Theme.of(context).textTheme.titleMedium,
              ),

              const SizedBox(height: 14),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: icons.map(buildIcon).toList(),
              ),

              const SizedBox(height: 30),

              Text(
                "Choose a color",
                style: Theme.of(context).textTheme.titleMedium,
              ),

              const SizedBox(height: 14),

              Wrap(
                spacing: 14,
                runSpacing: 14,
                children: colors.map(buildColor).toList(),
              ),

              const SizedBox(height: 40),

              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.check),
                label: Text(
  widget.group == null
      ? "Create Group"
      : "Save Changes",
),
              ),
            ],
          ),
        ),
      ),
    );
  }
}