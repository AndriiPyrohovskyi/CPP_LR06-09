import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

class SubjectsScreen extends StatefulWidget {
  const SubjectsScreen({super.key});

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppProvider>().loadSubjects();
      context.read<AppProvider>().loadTeachers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Предмети'),
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(child: Text('Помилка: ${provider.error}'));
          }

          if (provider.subjects.isEmpty) {
            return const Center(child: Text('Немає предметів'));
          }

          return ListView.builder(
            itemCount: provider.subjects.length,
            itemBuilder: (context, index) {
              final subject = provider.subjects[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(subject.name),
                  subtitle: Text(
                    'Годин на тиждень: ${subject.hoursPerWeek}\n'
                    'Викладач: ${subject.teacher?.name ?? "Не призначено"}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.person_add),
                        onPressed: () => _assignTeacher(subject),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteSubject(subject.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addSubject,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addSubject() {
    final nameController = TextEditingController();
    final hoursController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Додати предмет'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Назва'),
            ),
            TextField(
              controller: hoursController,
              decoration: const InputDecoration(labelText: 'Годин на тиждень'),
              keyboardType: TextInputType.number,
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
              final subject = Subject(
                id: '',
                name: nameController.text,
                hoursPerWeek: int.parse(hoursController.text),
              );
              context.read<AppProvider>().createSubject(subject);
              Navigator.pop(context);
            },
            child: const Text('Додати'),
          ),
        ],
      ),
    );
  }

  void _assignTeacher(Subject subject) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Призначити вчителя'),
        content: Consumer<AppProvider>(
          builder: (context, provider, child) {
            if (provider.teachers.isEmpty) {
              return const Text('Немає доступних вчителів');
            }

            return DropdownButton<String>(
              isExpanded: true,
              items: provider.teachers.map((teacher) {
                return DropdownMenuItem<String>(
                  value: teacher.id,
                  child: Text(teacher.name),
                );
              }).toList(),
              onChanged: (teacherId) {
                if (teacherId != null) {
                  provider.assignTeacher(subject.id, teacherId);
                  Navigator.pop(context);
                }
              },
              hint: const Text('Оберіть вчителя'),
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Скасувати'),
          ),
        ],
      ),
    );
  }

  void _deleteSubject(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Видалити предмет?'),
        content: const Text('Ця дія незворотна'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Скасувати'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().deleteSubject(id);
              Navigator.pop(context);
            },
            child: const Text('Видалити'),
          ),
        ],
      ),
    );
  }
}
