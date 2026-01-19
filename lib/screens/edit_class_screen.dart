// AI-ASSISTED: หน้า Edit Class สำหรับแก้ไขข้อมูลวิชา
import 'package:flutter/material.dart';
import '../models/class_model.dart';
import '../widgets/animated_button.dart';

class EditClassScreen extends StatefulWidget {
  const EditClassScreen({super.key});

  @override
  State<EditClassScreen> createState() => _EditClassScreenState();
}

class _EditClassScreenState extends State<EditClassScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _timeController;
  late TextEditingController _roomController;
  late ClassModel _classItem;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _classItem = ModalRoute.of(context)!.settings.arguments as ClassModel;
      _nameController = TextEditingController(text: _classItem.name);
      _timeController = TextEditingController(text: _classItem.time);
      _roomController = TextEditingController(text: _classItem.room);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _timeController.dispose();
    _roomController.dispose();
    super.dispose();
  }

  
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกชื่อวิชา';
    }
    return null;
  }

  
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

  
  String? _validateRoom(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกห้องเรียน';
    }
    return null;
  }

  void _saveClass() {
    if (_formKey.currentState!.validate()) {
      final updatedClass = _classItem.copyWith(
        name: _nameController.text,
        time: _timeController.text,
        room: _roomController.text,
      );
      Navigator.pop(context, updatedClass);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แก้ไขวิชา'),
        centerTitle: true,
        actions: [          
          AnimatedButton(
            onPressed: _saveClass,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                Icons.save,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [              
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
