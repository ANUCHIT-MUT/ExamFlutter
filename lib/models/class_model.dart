// AI-ASSISTED: Model สำหรับเก็บข้อมูลวิชาเรียน
class ClassModel {
  final String id;
  String name;
  String time;
  String room;

  ClassModel({
    required this.id,
    required this.name,
    required this.time,
    required this.room,
  });

  // AI-ASSISTED: copyWith method สำหรับสร้าง object ใหม่พร้อมแก้ไขบาง field
  ClassModel copyWith({
    String? name,
    String? time,
    String? room,
  }) {
    return ClassModel(
      id: id,
      name: name ?? this.name,
      time: time ?? this.time,
      room: room ?? this.room,
    );
  }
}
