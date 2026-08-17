import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/session_model.dart';
import '../../groups/models/group_model.dart';

class SessionController extends GetxController {
  var savedSessions = <Session>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSessions();
  }

  Future<void> saveSession(String title, List<Group> groups, int totalStudents) async {
    final prefs = await SharedPreferences.getInstance();
    Session newSession = Session(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.isEmpty ? "Untitled Session" : title,
      date: DateTime.now().toString().split(' ')[0],
      groups: groups,
      totalStudents: totalStudents,
    );

    savedSessions.insert(0, newSession);
    List<String> encoded = savedSessions.map((s) => jsonEncode(s.toJson())).toList();
    await prefs.setStringList('sessions', encoded);
  }

  Future<void> loadSessions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? encoded = prefs.getStringList('sessions');
    if (encoded != null) {
      savedSessions.assignAll(
        encoded.map((item) => Session.fromJson(jsonDecode(item))).toList(),
      );
    }
  }

  void deleteSession(String id) async {
    savedSessions.removeWhere((s) => s.id == id);
    final prefs = await SharedPreferences.getInstance();
    List<String> encoded = savedSessions.map((s) => jsonEncode(s.toJson())).toList();
    await prefs.setStringList('sessions', encoded);
  }
}