import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppProvider>().loadGrades();
      context.read<AppProvider>().loadStudents();
      context.read<AppProvider>().loadSubjects();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Оцінки'),
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(child: Text('Помилка: ${provider.error}'));
          }

          if (provider.grades.isEmpty) {
            return const Center(child: Text('Немає оцінок'));
          }

          return ListView.builder(
            itemCount: provider.grades.length,
            itemBuilder: (context, index) {
              final grade = provider.grades[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text('Оцінка: ${grade.score}'),
                  subtitle: Text(
                    'Предмет: ${grade.subject?.name ?? "Невідомо"}\n'
                    'Дата: ${grade.date.toIso8601String().split('T')[0]}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deleteGrade(grade.id),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addGrade,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addGrade() {
    final provider = context.read<AppProvider>();
    String? selectedStudentId;
    String? selectedSubjectId;
    final scoreController = TextEditingController();
    final dateController = TextEditingController(
      text: DateTime.now().toIso8601String().split('T')[0],
    );

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Додати оцінку'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: scoreController,
                  decoration: const InputDecoration(labelText: 'Оцінка (1-12)'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(labelText: 'Дата (YYYY-MM-DD)'),
                ),
                const SizedBox(height: 16),
                DropdownButton<String>(
                  isExpanded: true,
                  value: selectedStudentId,
                  items: provider.students.map((student) {
                    return DropdownMenuItem<String>(
                      value: student.id,
                      child: Text(student.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => selectedStudentId = value);
                  },
                  hint: const Text('Оберіть учня'),
                ),
                DropdownButton<String>(
                  isExpanded: true,
                  value: selectedSubjectId,
                  items: provider.subjects.map((subject) {
                    return DropdownMenuItem<String>(
                      value: subject.id,
                      child: Text(subject.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => selectedSubjectId = value);
                  },
                  hint: const Text('Оберіть предмет'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Скасувати'),
            ),
            TextButton(
              onPressed: () {
                if (selectedStudentId != null && selectedSubjectId != null) {
                  final grade = Grade(
                    id: '',
                    score: int.parse(scoreController.text),
                    date: DateTime.parse(dateController.text),
                    studentId: selectedStudentId!,
                    subjectId: selectedSubjectId!,
                  );
                  provider.createGrade(grade);
                  Navigator.pop(context);
                }
              },
              child: const Text('Додати'),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteGrade(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Видалити оцінку?'),
        content: const Text('Ця дія незворотна'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Скасувати'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().deleteGrade(id);
              Navigator.pop(context);
            },
            child: const Text('Видалити'),
          ),
        ],
      ),
    );
  }
}
