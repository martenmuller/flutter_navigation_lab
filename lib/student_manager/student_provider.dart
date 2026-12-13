// file: lib/student_provider.dart
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_navigation_lab/student_manager/student.dart';

import 'package:localstorage/localstorage.dart';

class StudentProvider with ChangeNotifier {
  final LocalStorage localStorage;
  List<Student> _students = [];

  StudentProvider({required this.localStorage}) {
    _loadStudentsFromStorage();
  }

  List<Student> get students => _students;

  void _loadStudentsFromStorage() async {
    var data = localStorage.getItem('students');
    if (data != null) {
      _students = List<Student>.from(
        (jsonDecode(data) as List).map(
          (item) => Student.fromMap(item as Map<String, dynamic>),
        ),
      );
      notifyListeners();
    }
  }

  void addStudent(Student student) {
    _students.add(student);
    _saveToStorage();
    notifyListeners();
  }

  void deleteStudent(int id) {
    _students.removeWhere((element) => element.id == id);
    _saveToStorage();
    notifyListeners();
  }

  void updateStudent(Student student) {
    var index = _students.indexWhere((element) => element.id == student.id);
    if (index != -1) {
      _students[index] = student;
      _saveToStorage();
      notifyListeners();
    }
  }

  void _saveToStorage() {
    localStorage.setItem(
      'students',
      jsonEncode(_students.map((student) => student.toMap()).toList()),
    );
  }
}

class StudentProvider111 with ChangeNotifier {
  List<Student> _students = [];

  List<Student> get students => _students;

  void addStudent(Student student) {
    _students.add(student);
    notifyListeners();
  }

  void deleteStudent(int id) {
    _students.removeWhere((student) => student.id == id);
    notifyListeners();
  }

  void updateStudent(Student updatedStudent) {
    var index = _students.indexWhere(
      (student) => student.id == updatedStudent.id,
    );
    if (index != -1) {
      _students[index] = updatedStudent;
      notifyListeners();
    }
  }
}
