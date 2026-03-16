import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class AppProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Student> _students = [];
  List<Teacher> _teachers = [];
  List<Subject> _subjects = [];
  List<Schedule> _schedules = [];
  List<Grade> _grades = [];

  bool _loading = false;
  String? _error;

  List<Student> get students => _students;
  List<Teacher> get teachers => _teachers;
  List<Subject> get subjects => _subjects;
  List<Schedule> get schedules => _schedules;
  List<Grade> get grades => _grades;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> loadStudents({String? classNumber, String? subjectId}) async {
    _setLoading(true);
    try {
      _students = await _apiService.getStudents(
        classNumber: classNumber,
        subjectId: subjectId,
      );
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> createStudent(Student student) async {
    _setLoading(true);
    try {
      await _apiService.createStudent(student);
      await loadStudents();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> updateStudent(String id, Student student) async {
    _setLoading(true);
    try {
      await _apiService.updateStudent(id, student);
      await loadStudents();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> deleteStudent(String id) async {
    _setLoading(true);
    try {
      await _apiService.deleteStudent(id);
      await loadStudents();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<GradeReport?> getStudentReport(String id) async {
    try {
      return await _apiService.getStudentReport(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<void> loadTeachers() async {
    _setLoading(true);
    try {
      _teachers = await _apiService.getTeachers();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> createTeacher(Teacher teacher) async {
    _setLoading(true);
    try {
      await _apiService.createTeacher(teacher);
      await loadTeachers();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> deleteTeacher(String id) async {
    _setLoading(true);
    try {
      await _apiService.deleteTeacher(id);
      await loadTeachers();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> loadSubjects() async {
    _setLoading(true);
    try {
      _subjects = await _apiService.getSubjects();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> createSubject(Subject subject) async {
    _setLoading(true);
    try {
      await _apiService.createSubject(subject);
      await loadSubjects();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> assignTeacher(String subjectId, String teacherId) async {
    _setLoading(true);
    try {
      await _apiService.assignTeacher(subjectId, teacherId);
      await loadSubjects();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> deleteSubject(String id) async {
    _setLoading(true);
    try {
      await _apiService.deleteSubject(id);
      await loadSubjects();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> loadSchedules({String? classNumber, String? day}) async {
    _setLoading(true);
    try {
      _schedules = await _apiService.getSchedules(
        classNumber: classNumber,
        day: day,
      );
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> createSchedule(Schedule schedule) async {
    _setLoading(true);
    try {
      await _apiService.createSchedule(schedule);
      await loadSchedules();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> updateSchedule(String id, Schedule schedule) async {
    _setLoading(true);
    try {
      await _apiService.updateSchedule(id, schedule);
      await loadSchedules();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> deleteSchedule(String id) async {
    _setLoading(true);
    try {
      await _apiService.deleteSchedule(id);
      await loadSchedules();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> loadGrades() async {
    _setLoading(true);
    try {
      _grades = await _apiService.getGrades();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> createGrade(Grade grade) async {
    _setLoading(true);
    try {
      await _apiService.createGrade(grade);
      await loadGrades();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> deleteGrade(String id) async {
    _setLoading(true);
    try {
      await _apiService.deleteGrade(id);
      await loadGrades();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }
}
