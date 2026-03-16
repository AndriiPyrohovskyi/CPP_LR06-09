import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'screens/students_screen.dart';
import 'screens/teachers_screen.dart';
import 'screens/subjects_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/grades_screen.dart';
import 'screens/reports_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: MaterialApp(
        title: 'Управління школою',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const StudentsScreen(),
    const TeachersScreen(),
    const SubjectsScreen(),
    const ScheduleScreen(),
    const GradesScreen(),
    const ReportsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.people),
            label: 'Учні',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Вчителі',
          ),
          NavigationDestination(
            icon: Icon(Icons.book),
            label: 'Предмети',
          ),
          NavigationDestination(
            icon: Icon(Icons.schedule),
            label: 'Розклад',
          ),
          NavigationDestination(
            icon: Icon(Icons.grade),
            label: 'Оцінки',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics),
            label: 'Звіти',
          ),
        ],
      ),
    );
  }
}
