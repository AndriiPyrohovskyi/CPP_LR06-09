import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000';

  Future<List<Student>> getStudents({String? classNumber, String? subjectId}) async {
    String url = '$baseUrl/students';
    if (classNumber != null) {
      url += '?class=$classNumber';
    } else if (subjectId != null) {
      url += '?subject=$subjectId';
    }
    
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Student.fromJson(json)).toList();
    }
    throw Exception('Failed to load students');
  }

  Future<Student> getStudent(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/students/$id'));
    if (response.statusCode == 200) {
      return Student.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to load student');
  }

  Future<Student> createStudent(Student student) async {
    final response = await http.post(
      Uri.parse('$baseUrl/students'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(student.toJson()),
    );
    if (response.statusCode == 201) {
      return Student.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to create student');
  }

  Future<Student> updateStudent(String id, Student student) async {
    final response = await http.put(
      Uri.parse('$baseUrl/students/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(student.toJson()),
    );
    if (response.statusCode == 200) {
      return Student.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to update student');
  }

  Future<void> deleteStudent(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/students/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete student');
    }
  }

  Future<GradeReport> getStudentReport(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/students/$id/report'));
    if (response.statusCode == 200) {
      return GradeReport.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to load report');
  }

  Future<List<Teacher>> getTeachers() async {
    final response = await http.get(Uri.parse('$baseUrl/teachers'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Teacher.fromJson(json)).toList();
    }
    throw Exception('Failed to load teachers');
  }

  Future<Teacher> createTeacher(Teacher teacher) async {
    final response = await http.post(
      Uri.parse('$baseUrl/teachers'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(teacher.toJson()),
    );
    if (response.statusCode == 201) {
      return Teacher.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to create teacher');
  }

  Future<void> deleteTeacher(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/teachers/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete teacher');
    }
  }

  Future<List<Subject>> getSubjects() async {
    final response = await http.get(Uri.parse('$baseUrl/subjects'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Subject.fromJson(json)).toList();
    }
    throw Exception('Failed to load subjects');
  }

  Future<Subject> createSubject(Subject subject) async {
    final response = await http.post(
      Uri.parse('$baseUrl/subjects'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(subject.toJson()),
    );
    if (response.statusCode == 201) {
      return Subject.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to create subject');
  }

  Future<Subject> assignTeacher(String subjectId, String teacherId) async {
    final response = await http.put(
      Uri.parse('$baseUrl/subjects/$subjectId/assign-teacher'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'teacherId': teacherId}),
    );
    if (response.statusCode == 200) {
      return Subject.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to assign teacher');
  }

  Future<void> deleteSubject(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/subjects/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete subject');
    }
  }

  Future<List<Schedule>> getSchedules({String? classNumber, String? day}) async {
    String url = '$baseUrl/schedules';
    if (classNumber != null) {
      url += '?class=$classNumber';
    } else if (day != null) {
      url += '?day=$day';
    }
    
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Schedule.fromJson(json)).toList();
    }
    throw Exception('Failed to load schedules');
  }

  Future<Schedule> createSchedule(Schedule schedule) async {
    final response = await http.post(
      Uri.parse('$baseUrl/schedules'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(schedule.toJson()),
    );
    if (response.statusCode == 201) {
      return Schedule.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to create schedule');
  }

  Future<Schedule> updateSchedule(String id, Schedule schedule) async {
    final response = await http.put(
      Uri.parse('$baseUrl/schedules/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(schedule.toJson()),
    );
    if (response.statusCode == 200) {
      return Schedule.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to update schedule');
  }

  Future<void> deleteSchedule(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/schedules/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete schedule');
    }
  }

  Future<Grade> createGrade(Grade grade) async {
    final response = await http.post(
      Uri.parse('$baseUrl/grades'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(grade.toJson()),
    );
    if (response.statusCode == 201) {
      return Grade.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to create grade');
  }

  Future<List<Grade>> getGrades() async {
    final response = await http.get(Uri.parse('$baseUrl/grades'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Grade.fromJson(json)).toList();
    }
    throw Exception('Failed to load grades');
  }

  Future<void> deleteGrade(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/grades/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete grade');
    }
  }
}
