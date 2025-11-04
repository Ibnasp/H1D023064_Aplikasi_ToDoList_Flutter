import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../routes/app_pages.dart';
import 'home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () {
              Get.toNamed(Routes.calendar);
            },
          ),
        ],
      ),
      body: Obx(() {
        final today = DateTime.now();
        final todayTasks = controller.tasks.where((task) {
          return task["date"].year == today.year &&
              task["date"].month == today.month &&
              task["date"].day == today.day;
        }).toList();

        final otherTasks = controller.tasks.where((task) {
          return !(task["date"].year == today.year &&
              task["date"].month == today.month &&
              task["date"].day == today.day);
        }).toList();

        return Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const Text(
                "Tugas Hari Ini",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              if (todayTasks.isEmpty)
                const Text("Belum ada tugas untuk hari ini."),
              ...todayTasks.map((task) => Card(
                    elevation: 2,
                    child: ListTile(
                      leading: const Icon(Icons.check_circle_outline),
                      title: Text(task["title"]),
                      subtitle: Text(DateFormat('dd MMM yyyy').format(task["date"])),
                      onTap: () {
                        Get.toNamed(Routes.taskDetail, arguments: task);
                      },
                    ),
                  )),

              const SizedBox(height: 20),
              const Text(
                "Tugas Lainnya",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              if (otherTasks.isEmpty)
                const Text("Tidak ada tugas lain."),
              ...otherTasks.map((task) => Card(
                    elevation: 2,
                    child: ListTile(
                      leading: const Icon(Icons.circle_outlined),
                      title: Text(task["title"]),
                      subtitle: Text(DateFormat('dd MMM yyyy').format(task["date"])),
                      onTap: () {
                        Get.toNamed(Routes.taskDetail, arguments: task);
                      },
                    ),
                  )),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () {
          Get.toNamed(Routes.addTask);
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}
