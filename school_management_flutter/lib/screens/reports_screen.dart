import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String? _selectedClass;
  final List<String> _classes = ['5А', '5Б', '6А', '6Б', '7А'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppProvider>().loadStudents();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Звіти про оцінки'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Оберіть клас',
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedClass,
                    items: _classes.map((classNum) {
                      return DropdownMenuItem<String>(
                        value: classNum,
                        child: Text(classNum),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedClass = value;
                      });
                      if (value != null) {
                        context.read<AppProvider>().loadStudents(classNumber: value);
                      }
                    },
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: _selectedClass != null ? _generateClassReport : null,
                  icon: const Icon(Icons.assessment),
                  label: const Text('Звіт по класу'),
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<AppProvider>(
              builder: (context, provider, child) {
                if (provider.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.error != null) {
                  return Center(child: Text('Помилка: ${provider.error}'));
                }

                if (provider.students.isEmpty) {
                  return const Center(
                    child: Text('Оберіть клас для перегляду учнів'),
                  );
                }

                return ListView.builder(
                  itemCount: provider.students.length,
                  itemBuilder: (context, index) {
                    final student = provider.students[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(student.name[0]),
                        ),
                        title: Text(student.name),
                        subtitle: Text('Клас: ${student.classNumber}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.assessment),
                          onPressed: () => _showStudentReport(student.id),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showStudentReport(String studentId) async {
    final report = await context.read<AppProvider>().getStudentReport(studentId);
    if (!mounted) return;

    if (report == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Помилка завантаження звіту')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Звіт: ${report.student.name}'),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Учень: ${report.student.name}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text('Клас: ${report.student.classNumber}'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (report.subjects.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text('Немає оцінок'),
                    ),
                  )
                else
                  ...report.subjects.map((subj) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  subj.subject,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: _getGradeColor(subj.average),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  subj.average.toStringAsFixed(2),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: subj.grades.map((grade) => Chip(
                              label: Text(
                                grade.toString(),
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              backgroundColor: _getGradeColor(grade.toDouble()),
                              labelStyle: const TextStyle(color: Colors.white),
                            )).toList(),
                          ),
                        ],
                      ),
                    ),
                  )),
                const SizedBox(height: 16),
                if (report.subjects.isNotEmpty)
                  Card(
                    color: Colors.green.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Загальний середній бал:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _calculateOverallAverage(report.subjects).toStringAsFixed(2),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Закрити'),
          ),
        ],
      ),
    );
  }

  void _generateClassReport() async {
    if (_selectedClass == null) return;

    final students = context.read<AppProvider>().students;
    if (students.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Немає учнів у цьому класі')),
      );
      return;
    }

    final reports = <GradeReport>[];
    for (final student in students) {
      final report = await context.read<AppProvider>().getStudentReport(student.id);
      if (report != null) {
        reports.add(report);
      }
    }

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Звіт по класу $_selectedClass'),
        content: SizedBox(
          width: double.maxFinite,
          height: 500,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Клас: $_selectedClass',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('Кількість учнів: ${reports.length}'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ...reports.map((report) {
                  final overallAvg = _calculateOverallAverage(report.subjects);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: _getGradeColor(overallAvg),
                        child: Text(
                          overallAvg.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(report.student.name),
                      subtitle: Text(
                        'Предметів: ${report.subjects.length}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.visibility),
                        onPressed: () {
                          Navigator.pop(context);
                          _showStudentReport(report.student.id);
                        },
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Закрити'),
          ),
        ],
      ),
    );
  }

  double _calculateOverallAverage(List<SubjectGrade> subjects) {
    if (subjects.isEmpty) return 0;
    final sum = subjects.fold<double>(0, (sum, subj) => sum + subj.average);
    return sum / subjects.length;
  }

  Color _getGradeColor(double grade) {
    if (grade >= 10) return Colors.green;
    if (grade >= 7) return Colors.blue;
    if (grade >= 4) return Colors.orange;
    return Colors.red;
  }
}
