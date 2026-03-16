import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  String? _filterClass;
  String? _filterDay;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppProvider>().loadSchedules();
      context.read<AppProvider>().loadSubjects();
      context.read<AppProvider>().loadTeachers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Розклад'),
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

          if (provider.schedules.isEmpty) {
            return const Center(child: Text('Немає розкладу'));
          }

          return ListView.builder(
            itemCount: provider.schedules.length,
            itemBuilder: (context, index) {
              final schedule = provider.schedules[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(schedule.subject?.name ?? 'Предмет'),
                  subtitle: Text(
                    'День: ${schedule.dayOfWeek}\n'
                    'Час: ${schedule.time}\n'
                    'Клас: ${schedule.classNumber}\n'
                    'Викладач: ${schedule.teacher?.name ?? "Не призначено"}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _editSchedule(schedule),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteSchedule(schedule.id),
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
        onPressed: _addSchedule,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Фільтр'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Клас'),
              onChanged: (value) => _filterClass = value,
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'День тижня'),
              onChanged: (value) => _filterDay = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AppProvider>().loadSchedules();
              _filterClass = null;
              _filterDay = null;
            },
            child: const Text('Скинути'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AppProvider>().loadSchedules(
                classNumber: _filterClass?.isNotEmpty == true ? _filterClass : null,
                day: _filterDay?.isNotEmpty == true ? _filterDay : null,
              );
            },
            child: const Text('Застосувати'),
          ),
        ],
      ),
    );
  }

  void _addSchedule() {
    final provider = context.read<AppProvider>();
    String? selectedSubjectId;
    String? selectedTeacherId;
    final dayController = TextEditingController();
    final timeController = TextEditingController();
    final classController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Додати заняття'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: dayController,
                  decoration: const InputDecoration(labelText: 'День тижня'),
                ),
                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(labelText: 'Час'),
                ),
                TextField(
                  controller: classController,
                  decoration: const InputDecoration(labelText: 'Клас'),
                ),
                const SizedBox(height: 16),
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
                DropdownButton<String>(
                  isExpanded: true,
                  value: selectedTeacherId,
                  items: provider.teachers.map((teacher) {
                    return DropdownMenuItem<String>(
                      value: teacher.id,
                      child: Text(teacher.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => selectedTeacherId = value);
                  },
                  hint: const Text('Оберіть вчителя'),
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
                if (selectedSubjectId != null && selectedTeacherId != null) {
                  final schedule = Schedule(
                    id: '',
                    dayOfWeek: dayController.text,
                    time: timeController.text,
                    classNumber: classController.text,
                    subjectId: selectedSubjectId!,
                    teacherId: selectedTeacherId!,
                  );
                  provider.createSchedule(schedule);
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

  void _editSchedule(Schedule schedule) {
    final provider = context.read<AppProvider>();
    String? selectedSubjectId = schedule.subjectId;
    String? selectedTeacherId = schedule.teacherId;
    final dayController = TextEditingController(text: schedule.dayOfWeek);
    final timeController = TextEditingController(text: schedule.time);
    final classController = TextEditingController(text: schedule.classNumber);

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Редагувати заняття'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: dayController,
                  decoration: const InputDecoration(labelText: 'День тижня'),
                ),
                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(labelText: 'Час'),
                ),
                TextField(
                  controller: classController,
                  decoration: const InputDecoration(labelText: 'Клас'),
                ),
                const SizedBox(height: 16),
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
                DropdownButton<String>(
                  isExpanded: true,
                  value: selectedTeacherId,
                  items: provider.teachers.map((teacher) {
                    return DropdownMenuItem<String>(
                      value: teacher.id,
                      child: Text(teacher.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => selectedTeacherId = value);
                  },
                  hint: const Text('Оберіть вчителя'),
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
                if (selectedSubjectId != null && selectedTeacherId != null) {
                  final updatedSchedule = Schedule(
                    id: schedule.id,
                    dayOfWeek: dayController.text,
                    time: timeController.text,
                    classNumber: classController.text,
                    subjectId: selectedSubjectId!,
                    teacherId: selectedTeacherId!,
                  );
                  provider.updateSchedule(schedule.id, updatedSchedule);
                  Navigator.pop(context);
                }
              },
              child: const Text('Зберегти'),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteSchedule(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Видалити заняття?'),
        content: const Text('Ця дія незворотна'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Скасувати'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().deleteSchedule(id);
              Navigator.pop(context);
            },
            child: const Text('Видалити'),
          ),
        ],
      ),
    );
  }
}
