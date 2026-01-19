// AI-ASSISTED: หน้า Add Class พร้อม Form และ Validation 3 fields
import 'package:flutter/material.dart';
import '../models/class_model.dart';
import '../widgets/animated_button.dart';

class AddClassScreen extends StatefulWidget {
  const AddClassScreen({super.key});

  @override
  State<AddClassScreen> createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _timeController = TextEditingController();
  final _roomController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _timeController.dispose();
    _roomController.dispose();
    super.dispose();
  }

  // AI-ASSISTED: Validation - ชื่อวิชาต้องไม่ว่าง
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกชื่อวิชา';
    }
    return null;
  }

  // AI-ASSISTED: Validation - เวลาเรียนต้องอยู่ในรูปแบบ HH:MM
  String? _validateTime(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกเวลาเรียน';
    }
    final timeRegex = RegExp(r'^([01]?[0-9]|2[0-3]):[0-5][0-9]$');
    if (!timeRegex.hasMatch(value)) {
      return 'รูปแบบเวลาไม่ถูก ต้องเป็น HH:MM';
    }
    return null;
  }

  // AI-ASSISTED: Validation - ห้องเรียนต้องไม่ว่าง
  String? _validateRoom(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกห้องเรียน';
    }
    return null;
  }

  void _saveClass() {
    if (_formKey.currentState!.validate()) {
      final newClass = ClassModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        time: _timeController.text,
        room: _roomController.text,
      );
      Navigator.pop(context, newClass);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มวิชา'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        // AI-ASSISTED: Form พร้อม 3 TextFormField และ Validation
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // AI-ASSISTED: Field 1 - ชื่อวิชา
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'ชื่อวิชา',
                  hintText: 'เช่น คณิตศาสตร์',
                  prefixIcon: const Icon(Icons.book),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: _validateName,
              ),
              const SizedBox(height: 20),
              // AI-ASSISTED: Field 2 - เวลาเรียน
              TextFormField(
                controller: _timeController,
                decoration: InputDecoration(
                  labelText: 'เวลาเรียน',
                  hintText: 'เช่น 09:00',
                  prefixIcon: const Icon(Icons.access_time),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: TextInputType.datetime,
                validator: _validateTime,
              ),
              const SizedBox(height: 20),
              // AI-ASSISTED: Field 3 - ห้องเรียน
              TextFormField(
                controller: _roomController,
                decoration: InputDecoration(
                  labelText: 'ห้องเรียน',
                  hintText: 'เช่น A301',
                  prefixIcon: const Icon(Icons.room),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: _validateRoom,
              ),
              const SizedBox(height: 32),
              // AI-ASSISTED: ปุ่มบันทึกพร้อม Animation
              AnimatedButton(
                onPressed: _saveClass,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'บันทึก',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
