import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  String? _filterClass;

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
        title: const Text('Учні'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(child: Text('Помилка: ${provider.error}'));
          }

          if (provider.students.isEmpty) {
            return const Center(child: Text('Немає учнів'));
          }

          return ListView.builder(
            itemCount: provider.students.length,
            itemBuilder: (context, index) {
              final student = provider.students[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(student.name),
                  subtitle: Text('Клас: ${student.classNumber}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.assessment),
                        onPressed: () => _showReport(student.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteStudent(student.id),
                      ),
                    ],
                  ),
                  onTap: () => _editStudent(student),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addStudent,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Фільтр по класу'),
        content: TextField(
          decoration: const InputDecoration(hintText: 'Введіть клас'),
          onChanged: (value) => _filterClass = value,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AppProvider>().loadStudents();
              _filterClass = null;
            },
            child: const Text('Скинути'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (_filterClass != null && _filterClass!.isNotEmpty) {
                context.read<AppProvider>().loadStudents(classNumber: _filterClass);
              }
            },
            child: const Text('Застосувати'),
          ),
        ],
      ),
    );
  }

  void _addStudent() {
    final nameController = TextEditingController();
    final dateController = TextEditingController();
    final classController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Додати учня'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Ім\'я'),
            ),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(labelText: 'Дата народження (YYYY-MM-DD)'),
            ),
            TextField(
              controller: classController,
              decoration: const InputDecoration(labelText: 'Клас'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Скасувати'),
          ),
          TextButton(
            onPressed: () {
              final student = Student(
                id: '',
                name: nameController.text,
                birthDate: DateTime.parse(dateController.text),
                classNumber: classController.text,
              );
              context.read<AppProvider>().createStudent(student);
              Navigator.pop(context);
            },
            child: const Text('Додати'),
          ),
        ],
      ),
    );
  }

  void _editStudent(Student student) {
    final nameController = TextEditingController(text: student.name);
    final dateController = TextEditingController(
      text: student.birthDate.toIso8601String().split('T')[0],
    );
    final classController = TextEditingController(text: student.classNumber);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Редагувати учня'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Ім\'я'),
            ),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(labelText: 'Дата народження (YYYY-MM-DD)'),
            ),
            TextField(
              controller: classController,
              decoration: const InputDecoration(labelText: 'Клас'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Скасувати'),
          ),
          TextButton(
            onPressed: () {
              final updatedStudent = Student(
                id: student.id,
                name: nameController.text,
                birthDate: DateTime.parse(dateController.text),
                classNumber: classController.text,
              );
              context.read<AppProvider>().updateStudent(student.id, updatedStudent);
              Navigator.pop(context);
            },
            child: const Text('Зберегти'),
          ),
        ],
      ),
    );
  }

  void _deleteStudent(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Видалити учня?'),
        content: const Text('Ця дія незворотна'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Скасувати'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().deleteStudent(id);
              Navigator.pop(context);
            },
            child: const Text('Видалити'),
          ),
        ],
      ),
    );
  }

  void _showReport(String id) async {
    final report = await context.read<AppProvider>().getStudentReport(id);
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
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Клас: ${report.student.classNumber}'),
              const SizedBox(height: 16),
              ...report.subjects.map((subj) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subj.subject,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text('Оцінки: ${subj.grades.join(", ")}'),
                    Text('Середній бал: ${subj.average.toStringAsFixed(2)}'),
                    const Divider(),
                  ],
                ),
              )),
            ],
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
}
