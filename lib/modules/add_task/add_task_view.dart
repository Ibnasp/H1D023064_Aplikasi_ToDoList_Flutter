import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddTaskView extends StatelessWidget {
  const AddTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(decoration: const InputDecoration(labelText: 'Judul Tugas')),
            TextField(decoration: const InputDecoration(labelText: 'Deskripsi')),
            TextField(decoration: const InputDecoration(labelText: 'Tanggal Deadline')),
            TextField(decoration: const InputDecoration(labelText: 'Kategori')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
