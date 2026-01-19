// AI-ASSISTED: หน้า Class List พร้อม ReorderableListView, Dismissible, Search
import 'package:flutter/material.dart';
import '../models/class_model.dart';
import '../widgets/animated_button.dart';

class ClassListScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final List<ClassModel> classes;
  final Function(List<ClassModel>) onClassesChanged;
  final Function(ClassModel) onAddClass;
  final Function(ClassModel) onUpdateClass;

  const ClassListScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.classes,
    required this.onClassesChanged,
    required this.onAddClass,
    required this.onUpdateClass,
  });

  @override
  State<ClassListScreen> createState() => _ClassListScreenState();
}

class _ClassListScreenState extends State<ClassListScreen> {
  // AI-ASSISTED: Search/Filter functionality
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  List<ClassModel> get _filteredClasses {
    if (_searchQuery.isEmpty) {
      return widget.classes;
    }
    return widget.classes
        .where((c) =>
            c.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            c.room.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  void _deleteClass(String id) {
    final newList = widget.classes.where((c) => c.id != id).toList();
    widget.onClassesChanged(newList);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ลบวิชาแล้ว')),
    );
  }

  // AI-ASSISTED: ReorderableListView callback สำหรับลากจัดลำดับ
  void _reorderClasses(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final newList = List<ClassModel>.from(widget.classes);
    final item = newList.removeAt(oldIndex);
    newList.insert(newIndex, item);
    widget.onClassesChanged(newList);
  }

  // AI-ASSISTED: แก้ไข error - ใช้ async/await เพื่อรับ result จาก Navigator
  Future<void> _goToAddClass() async {
    final result = await Navigator.pushNamed(context, '/add-class');
    if (result is ClassModel) {
      widget.onAddClass(result);
    }
  }

  Future<void> _goToEditClass(ClassModel classItem) async {
    final result = await Navigator.pushNamed(
      context,
      '/edit-class',
      arguments: classItem,
    );
    if (result is ClassModel) {
      widget.onUpdateClass(result);
    }
  }

  Future<void> _goToDetailClass(ClassModel classItem) async {
    final result = await Navigator.pushNamed(
      context,
      '/class-detail',
      arguments: classItem,
    );
    if (result is ClassModel) {
      widget.onUpdateClass(result);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('วิชาเรียนวันนี้'),
        centerTitle: true,
        actions: [
          // AI-ASSISTED: Dark Mode toggle button พร้อม Animation
          AnimatedButton(
            onPressed: widget.onToggleTheme,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // AI-ASSISTED: Search bar UI
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'ค้นหาวิชา...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
              ),
            ),
          ),
          Expanded(
            child: _filteredClasses.isEmpty
                // AI-ASSISTED: Empty state UI
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.school_outlined,
                          size: 80,
                          color: Theme.of(context).colorScheme.outlineVariant,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _searchQuery.isNotEmpty
                              ? 'ไม่พบวิชาที่ค้นหา'
                              : 'ยังไม่มีวิชาเรียน\nกดปุ่ม + เพื่อเพิ่มวิชา',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                        ),
                      ],
                    ),
                  )
                // AI-ASSISTED: ReorderableListView สำหรับลากจัดลำดับ
                : ReorderableListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredClasses.length,
                    onReorder: _reorderClasses,
                    // AI-ASSISTED: แก้ไข error - ปิด default drag handles เพื่อไม่ให้แสดงซ้ำ
                    buildDefaultDragHandles: false,
                    proxyDecorator: (child, index, animation) {
                      return Material(
                        elevation: 4,
                        borderRadius: BorderRadius.circular(12),
                        child: child,
                      );
                    },
                    itemBuilder: (context, index) {
                      final classItem = _filteredClasses[index];
                      // AI-ASSISTED: Dismissible 2 ทาง (ซ้าย=ลบ, ขวา=แก้ไข) พร้อม ValueKey
                      return Dismissible(
                        key: ValueKey(classItem.id),
                        // AI-ASSISTED: ปัดซ้าย = ลบ (background สีแดง)
                        background: Container(
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 20),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.delete, color: Colors.white),
                              SizedBox(width: 8),
                              Text('ลบ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        // AI-ASSISTED: ปัดขวา = แก้ไข (background สีน้ำเงิน)
                        secondaryBackground: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text('แก้ไข', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              SizedBox(width: 8),
                              Icon(Icons.edit, color: Colors.white),
                            ],
                          ),
                        ),
                        confirmDismiss: (direction) async {
                          if (direction == DismissDirection.startToEnd) {
                            return await showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('ยืนยันการลบ'),
                                content: Text('ต้องการลบวิชา "${classItem.name}" หรือไม่?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, false),
                                    child: const Text('ยกเลิก'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, true),
                                    child: const Text('ลบ', style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            _goToEditClass(classItem);
                            return false;
                          }
                        },
                        onDismissed: (direction) {
                          if (direction == DismissDirection.startToEnd) {
                            _deleteClass(classItem.id);
                          }
                        },
                        // AI-ASSISTED: Card UI สำหรับแต่ละรายการวิชา
                        child: Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            onTap: () => _goToDetailClass(classItem),
                            leading: CircleAvatar(
                              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                              child: Icon(
                                Icons.book,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            title: Text(
                              classItem.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('${classItem.time} • ${classItem.room}'),
                            // AI-ASSISTED: Drag handle สำหรับลากจัดลำดับ
                            trailing: ReorderableDragStartListener(
                              index: index,
                              child: const Icon(Icons.drag_handle),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      // AI-ASSISTED: FAB พร้อม Animation และ shadow
      floatingActionButton: AnimatedButton(
        onPressed: _goToAddClass,
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                // AI-ASSISTED: แก้ไข error - ใช้ withAlpha แทน withOpacity ที่ deprecated
                color: Theme.of(context).colorScheme.primary.withAlpha(77),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.add,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}
