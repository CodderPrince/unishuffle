import 'package:get/get.dart';
import '../features/home/screens/home_screen.dart';
import '../features/students/screens/student_screen.dart';
import '../features/topics/screens/topic_input_screen.dart';
import '../features/topics/screens/topic_library_screen.dart';
import '../features/groups/screens/group_config_screen.dart';
import '../features/lottery/screens/lottery_screen.dart';
import '../features/sessions/screens/result_screen.dart';
import '../features/sessions/screens/session_history_screen.dart';
import '../features/profile/screens/profile_screen.dart';

class AppPages {
  static const initial = '/home';

  static final routes = [
    GetPage(name: '/home', page: () => const HomeScreen()),
    GetPage(name: '/students', page: () => const StudentScreen()),
    GetPage(name: '/topics', page: () => const TopicInputScreen()),
    GetPage(name: '/topic-library', page: () => const TopicLibraryScreen()),
    GetPage(name: '/group-config', page: () => const GroupConfigScreen()),
    GetPage(name: '/lottery', page: () => const LotteryScreen()),
    GetPage(name: '/result', page: () => const ResultScreen()),
    GetPage(name: '/sessions', page: () => const SessionHistoryScreen()),
    GetPage(name: '/profile', page: () => const ProfileScreen()),
  ];
}