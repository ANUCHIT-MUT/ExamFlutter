// AI-ASSISTED: โครงสร้าง main.dart พร้อม Dark Mode และ Navigation routes
import 'package:flutter/material.dart';
import 'models/class_model.dart';
import 'screens/onboarding_screen.dart';
import 'screens/class_list_screen.dart';
import 'screens/add_class_screen.dart';
import 'screens/class_detail_screen.dart';
import 'screens/edit_class_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // AI-ASSISTED: State management สำหรับ Dark Mode toggle
  bool _isDarkMode = false;
  
  // AI-ASSISTED: ข้อมูลตัวอย่างวิชาเรียน
  List<ClassModel> _classes = [
    ClassModel(id: '1', name: 'คณิตศาสตร์', time: '09:00', room: 'A301'),
    ClassModel(id: '2', name: 'ภาษาอังกฤษ', time: '10:30', room: 'B205'),
    ClassModel(id: '3', name: 'ฟิสิกส์', time: '13:00', room: 'C102'),
  ];

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  // AI-ASSISTED: แก้ไข error - ใช้ List.from เพื่อสร้าง list ใหม่ให้ setState ทำงานถูกต้อง
  void _updateClasses(List<ClassModel> classes) {
    setState(() {
      _classes = List.from(classes);
    });
  }

  void _addClass(ClassModel newClass) {
    setState(() {
      _classes = [..._classes, newClass];
    });
  }

  void _updateClass(ClassModel updatedClass) {
    setState(() {
      final index = _classes.indexWhere((c) => c.id == updatedClass.id);
      if (index != -1) {
        _classes = List.from(_classes);
        _classes[index] = updatedClass;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Class Reminder',
      debugShowCheckedModeBanner: false,
      // AI-ASSISTED: Theme configuration พร้อม Material 3
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      // AI-ASSISTED: Dark Theme configuration
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const OnboardingScreen(),
      // AI-ASSISTED: แก้ไข error - ใช้ onGenerateRoute แทน onPopPage ที่ไม่มีใน MaterialApp
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/class-list':
            return MaterialPageRoute(
              builder: (_) => ClassListScreen(
                isDarkMode: _isDarkMode,
                onToggleTheme: _toggleTheme,
                classes: _classes,
                onClassesChanged: _updateClasses,
                onAddClass: _addClass,
                onUpdateClass: _updateClass,
              ),
            );
          case '/add-class':
            return MaterialPageRoute(
              builder: (_) => const AddClassScreen(),
            );
          case '/class-detail':
            return MaterialPageRoute(
              builder: (_) => const ClassDetailScreen(),
              settings: settings,
            );
          case '/edit-class':
            return MaterialPageRoute(
              builder: (_) => const EditClassScreen(),
              settings: settings,
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const OnboardingScreen(),
            );
        }
      },
    );
  }
}
