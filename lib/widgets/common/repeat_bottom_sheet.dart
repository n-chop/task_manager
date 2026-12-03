import 'package:flutter/material.dart';

import '../../models/repeat_type.dart';

class RepeatResult {
  final RepeatType repeat;
  final int interval;
  final List<int> weekdays;

  const RepeatResult({
    required this.repeat,
    required this.interval,
    required this.weekdays,
  });
}

class RepeatBottomSheet extends StatefulWidget {
  final RepeatType repeat;
  final int interval;
  final List<int> weekdays;

  const RepeatBottomSheet({
    super.key,
    required this.repeat,
    required this.interval,
    required this.weekdays,
  });

  @override
  State<RepeatBottomSheet> createState() => _RepeatBottomSheetState();
}

class _RepeatBottomSheetState extends State<RepeatBottomSheet> {
  late RepeatType repeat;
  late int interval;
  late List<int> weekdays;

  @override
  void initState() {
    super.initState();

    repeat = widget.repeat;
    interval = widget.interval;
    weekdays = List.from(widget.weekdays);
  }

  final dayNames = const [
    "Mon",
    "Tue",
    "Wed",
    "Thu",
    "Fri",
    "Sat",
    "Sun",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 12,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Repeat",
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<RepeatType>(
                initialValue: repeat,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                items: RepeatType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(_label(type)),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value == null) return;

                  setState(() {
                    repeat = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              if (repeat != RepeatType.none)
                Row(
                  children: [
                    const Text("Every"),

                    const SizedBox(width: 12),

                    SizedBox(
                      width: 80,
                      child: TextFormField(
                        initialValue: interval.toString(),
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          interval =
                              int.tryParse(value) ?? 1;

                          if (interval < 1) {
                            interval = 1;
                          }
                        },
                      ),
                    ),

                    const SizedBox(width: 12),

                    Text(_intervalLabel()),
                  ],
                ),

              if (repeat == RepeatType.custom) ...[
                const SizedBox(height: 28),

                Text(
                  "Repeat on",
                  style: Theme.of(context).textTheme.titleMedium,
                ),

                const SizedBox(height: 12),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(7, (index) {
                    final day = index + 1;

                    final selected =
                        weekdays.contains(day);

                    return FilterChip(
                      label: Text(dayNames[index]),
                      selected: selected,
                      onSelected: (_) {
                        setState(() {
                          if (selected) {
                            weekdays.remove(day);
                          } else {
                            weekdays.add(day);
                          }
                        });
                      },
                    );
                  }),
                ),
              ],

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      RepeatResult(
                        repeat: repeat,
                        interval: interval,
                        weekdays: weekdays,
                      ),
                    );
                  },
                  child: const Text("Done"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _label(RepeatType type) {
    switch (type) {
      case RepeatType.none:
        return "Never";

      case RepeatType.daily:
        return "Daily";

      case RepeatType.weekly:
        return "Weekly";

      case RepeatType.monthly:
        return "Monthly";

      case RepeatType.yearly:
        return "Yearly";

      case RepeatType.custom:
        return "Custom";
    }
  }

  String _intervalLabel() {
    switch (repeat) {
      case RepeatType.daily:
        return "day(s)";

      case RepeatType.weekly:
        return "week(s)";

      case RepeatType.monthly:
        return "month(s)";

      case RepeatType.yearly:
        return "year(s)";

      case RepeatType.custom:
        return "week(s)";

      case RepeatType.none:
        return "";
    }
  }
}