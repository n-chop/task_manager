import 'package:flutter/material.dart';

import 'selection_bottom_sheet.dart';
import 'selection_tile.dart';

class SelectableTile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  final List<String> options;

  final ValueChanged<String> onChanged;

  const SelectableTile({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.options,
    required this.onChanged,
  });

  void _openSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) => SelectionBottomSheet(
        title: title,
        options: options,
        selected: value,
        onSelected: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SelectionTile(
      title: title,
      value: value,
      icon: icon,
      onTap: () => _openSheet(context),
    );
  }
}