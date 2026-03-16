class Student {
  final String id;
  final String name;
  final DateTime birthDate;
  final String classNumber;
  final List<Grade>? grades;

  Student({
    required this.id,
    required this.name,
    required this.birthDate,
    required this.classNumber,
    this.grades,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      birthDate: DateTime.parse(json['birthDate']),
      classNumber: json['classNumber'],
      grades: json['grades'] != null
          ? (json['grades'] as List).map((g) => Grade.fromJson(g)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'birthDate': birthDate.toIso8601String().split('T')[0],
      'classNumber': classNumber,
    };
  }
}

class Grade {
  final String id;
  final int score;
  final DateTime date;
  final String studentId;
  final String subjectId;
  final Subject? subject;

  Grade({
    required this.id,
    required this.score,
    required this.date,
    required this.studentId,
    required this.subjectId,
    this.subject,
  });

  factory Grade.fromJson(Map<String, dynamic> json) {
    return Grade(
      id: json['id'],
      score: json['score'],
      date: DateTime.parse(json['date']),
      studentId: json['studentId'],
      subjectId: json['subjectId'],
      subject: json['subject'] != null ? Subject.fromJson(json['subject']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'score': score,
      'date': date.toIso8601String().split('T')[0],
      'studentId': studentId,
      'subjectId': subjectId,
    };
  }
}

class Subject {
  final String id;
  final String name;
  final int hoursPerWeek;
  final String? teacherId;
  final Teacher? teacher;

  Subject({
    required this.id,
    required this.name,
    required this.hoursPerWeek,
    this.teacherId,
    this.teacher,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'],
      name: json['name'],
      hoursPerWeek: json['hoursPerWeek'],
      teacherId: json['teacherId'],
      teacher: json['teacher'] != null ? Teacher.fromJson(json['teacher']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'hoursPerWeek': hoursPerWeek,
    };
  }
}

class Teacher {
  final String id;
  final String name;

  Teacher({
    required this.id,
    required this.name,
  });

  factory Teacher.fromJson(Map<String, dynamic> json) {
    return Teacher(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}

class Schedule {
  final String id;
  final String dayOfWeek;
  final String time;
  final String classNumber;
  final String subjectId;
  final String teacherId;
  final Subject? subject;
  final Teacher? teacher;

  Schedule({
    required this.id,
    required this.dayOfWeek,
    required this.time,
    required this.classNumber,
    required this.subjectId,
    required this.teacherId,
    this.subject,
    this.teacher,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) {
    return Schedule(
      id: json['id'],
      dayOfWeek: json['dayOfWeek'],
      time: json['time'],
      classNumber: json['classNumber'],
      subjectId: json['subjectId'],
      teacherId: json['teacherId'],
      subject: json['subject'] != null ? Subject.fromJson(json['subject']) : null,
      teacher: json['teacher'] != null ? Teacher.fromJson(json['teacher']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dayOfWeek': dayOfWeek,
      'time': time,
      'classNumber': classNumber,
      'subjectId': subjectId,
      'teacherId': teacherId,
    };
  }
}

class GradeReport {
  final StudentInfo student;
  final List<SubjectGrade> subjects;

  GradeReport({
    required this.student,
    required this.subjects,
  });

  factory GradeReport.fromJson(Map<String, dynamic> json) {
    return GradeReport(
      student: StudentInfo.fromJson(json['student']),
      subjects: (json['subjects'] as List)
          .map((s) => SubjectGrade.fromJson(s))
          .toList(),
    );
  }
}

class StudentInfo {
  final String id;
  final String name;
  final String classNumber;

  StudentInfo({
    required this.id,
    required this.name,
    required this.classNumber,
  });

  factory StudentInfo.fromJson(Map<String, dynamic> json) {
    return StudentInfo(
      id: json['id'],
      name: json['name'],
      classNumber: json['class'],
    );
  }
}

class SubjectGrade {
  final String subject;
  final List<int> grades;
  final double average;

  SubjectGrade({
    required this.subject,
    required this.grades,
    required this.average,
  });

  factory SubjectGrade.fromJson(Map<String, dynamic> json) {
    return SubjectGrade(
      subject: json['subject'],
      grades: (json['grades'] as List).cast<int>(),
      average: (json['average'] as num).toDouble(),
    );
  }
}
