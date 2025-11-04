import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import '../home/home_controller.dart';

class CalendarView extends StatelessWidget {
  const CalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    Map<DateTime, List<String>> eventMap = {};
    for (var task in controller.tasks) {
      final date = DateTime(
        task["date"].year,
        task["date"].month,
        task["date"].day,
      );
      if (eventMap[date] == null) {
        eventMap[date] = [];
      }
      eventMap[date]!.add(task["title"]);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalender Tugas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: TableCalendar(
        firstDay: DateTime.utc(2025, 1, 1),
        lastDay: DateTime.utc(2026, 12, 31),
        focusedDay: DateTime.now(),
        calendarFormat: CalendarFormat.month,
        eventLoader: (day) {
          return eventMap[DateTime(day.year, day.month, day.day)] ?? [];
        },
        calendarStyle: const CalendarStyle(
          markerDecoration: BoxDecoration(
            color: Colors.indigo,
            shape: BoxShape.circle,
          ),
          todayDecoration: BoxDecoration(
            color: Colors.indigoAccent,
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Colors.deepPurple,
            shape: BoxShape.circle,
          ),
        ),
        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        onDaySelected: (selectedDay, focusedDay) {
          final tasksToday =
              eventMap[DateTime(selectedDay.year, selectedDay.month, selectedDay.day)] ?? [];

          if (tasksToday.isEmpty) {
            Get.snackbar(
              'Tidak ada tugas',
              'Tidak ada tugas pada tanggal ini',
              backgroundColor: Colors.grey[200],
            );
          } else {
            Get.defaultDialog(
              title: 'Tugas Hari Ini',
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: tasksToday
                    .map((t) => ListTile(
                          leading: const Icon(Icons.check_circle_outline),
                          title: Text(t),
                        ))
                    .toList(),
              ),
            );
          }
        },
      ),
    );
  }
}