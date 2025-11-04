import 'package:get/get.dart';

class HomeController extends GetxController {
  final tasks = <Map<String, dynamic>>[
    {"title": "Belajar GetX", "date": DateTime(2025, 11, 4)},
    {"title": "Kerjain laporan KWU", "date": DateTime(2025, 11, 6)},
    {"title": "Presentasi Mobile", "date": DateTime(2025, 11, 6)},
    {"title": "Nugas PBO", "date": DateTime(2025, 11, 8)},
  ].obs;
}
