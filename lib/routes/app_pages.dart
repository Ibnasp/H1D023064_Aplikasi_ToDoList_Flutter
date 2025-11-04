import 'package:get/get.dart';
import '../modules/splash/splash_view.dart';
import '../modules/home/home_view.dart';
import '../modules/add_task/add_task_view.dart';
import '../modules/task_detail/task_detail_view.dart';
import '../modules/calendar/calendar_view.dart';
import '../modules/home/home_binding.dart';

part 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: Routes.splash, page: () => const SplashView()),
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(name: Routes.addTask, page: () => const AddTaskView()),
    GetPage(name: Routes.taskDetail, page: () => const TaskDetailView()),
    GetPage(name: Routes.calendar, page: () => const CalendarView()),
  ];
}
