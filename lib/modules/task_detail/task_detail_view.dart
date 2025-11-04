import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TaskDetailView extends StatelessWidget {
  const TaskDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Judul: Belajar GetX', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text('Deskripsi: Membuat aplikasi To-Do List menggunakan Flutter dan GetX.'),
            const SizedBox(height: 10),
            const Text('Tanggal Deadline: 4 Nov 2025'),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(onPressed: () {}, child: const Text('Tandai Selesai')),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Hapus'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
