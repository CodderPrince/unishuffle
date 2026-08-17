import 'package:get/get.dart';
import '../models/student_model.dart';

class StudentController extends GetxController {
  var students = <Student>[].obs;
  var searchQuery = ''.obs;

  List<Student> get filteredStudents {
    if (searchQuery.value.isEmpty) {
      return students;
    }
    return students
        .where((s) =>
    s.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
        s.id.contains(searchQuery.value))
        .toList();
  }

  List<Student> get activeStudents =>
      students.where((s) => !s.isAbsent).toList();

  void addStudent(String id, String name) {
    if (students.any((s) => s.id == id)) {
      Get.snackbar("Error", "Student ID $id already exists");
      return;
    }
    students.add(Student(id: id, name: name.isEmpty ? "Student $id" : name));
  }

  void generateRange(String prefix, int start, int count) {
    for (int i = 0; i < count; i++) {
      String id = "$prefix${start + i}";
      if (!students.any((s) => s.id == id)) {
        students.add(Student(id: id, name: "Student ${start + i}"));
      }
    }
  }

  void parseAndPaste(String rawText) {
    List<String> lines = rawText.split('\n');
    for (var line in lines) {
      line = line.trim();
      if (line.isEmpty) continue;
      List<String> parts = line.split(RegExp(r'\s+|,'));
      String id = parts[0];
      String name = parts.length > 1 ? parts.sublist(1).join(' ') : "Student $id";
      if (!students.any((s) => s.id == id)) {
        students.add(Student(id: id, name: name));
      }
    }
  }

  void toggleAbsent(String id) {
    int index = students.indexWhere((s) => s.id == id);
    if (index != -1) {
      students[index].isAbsent = !students[index].isAbsent;
      students.refresh();
    }
  }

  void removeStudent(String id) {
    students.removeWhere((s) => s.id == id);
  }

  void clearAll() {
    students.clear();
  }
}