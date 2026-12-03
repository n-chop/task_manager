import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../repositories/task_repository.dart';
import '../widgets/tasks/task_tile.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const SizedBox(height: 1),
      ),
      body: AnimatedBuilder(
        animation: TaskRepository.instance,
        builder: (context, _) {
          final tasks = TaskRepository.instance.tasks.where((task) {
            if (task.date == null) return false;

            return isSameDay(task.date, _selectedDay);
          }).toList();

          return Column(
            children: [
              TableCalendar(
                firstDay: DateTime(2020),
                lastDay: DateTime(2050),
                focusedDay: _focusedDay,

                eventLoader: (day) {
                  return TaskRepository.instance.tasks.where((task) {
                    if (task.date == null) return false;
                    return isSameDay(task.date, day);
                  }).toList();
                },

                selectedDayPredicate: (day) =>
                    isSameDay(day, _selectedDay),

                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },

                calendarStyle: CalendarStyle(
                  outsideDaysVisible: false,

                  todayDecoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),

                  selectedDecoration: const BoxDecoration(
                    color: Color(0xFF8C2F39),
                    shape: BoxShape.circle,
                  ),

                  markerDecoration: const BoxDecoration(
                    color: Color(0xFFFCB4B1),
                    shape: BoxShape.circle,
                  ),

                  weekendTextStyle: const TextStyle(
                    color: Colors.black87,
                  ),

                  defaultTextStyle: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),

                  selectedTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),

                  todayTextStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                headerStyle: const HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible: false,
                  leftChevronIcon: Icon(
                    Icons.chevron_left,
                    color: Color(0xFF8C2F39),
                  ),
                  rightChevronIcon: Icon(
                    Icons.chevron_right,
                    color: Color(0xFF8C2F39),
                  ),
                  titleTextStyle: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                daysOfWeekStyle: const DaysOfWeekStyle(
                  weekdayStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                  weekendStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              Container(
                height: 1,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                color: Colors.black12,
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Row(
                  children: [
                    Text(
                      "Tasks",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Spacer(),
                    Text(
                      "${tasks.length}",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),

              Expanded(
                child: tasks.isEmpty
                    ? const Center(
                          child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.event_available,
                              size: 52,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 16),
                            Text(
                              "Nothing planned",
                              style: TextStyle(fontSize: 18),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Enjoy your free day!",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: TaskTile(task: tasks[index]),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}