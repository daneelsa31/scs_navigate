import 'package:cloud_firestore/cloud_firestore.dart';

class StudentInsight {
  final String id;
  final String studentName;
  final String specialization;
  final String shortInsight;
  final String fullInsight;
  final bool isPublished;
  final bool isFeatured;
  final DateTime? createdAt;

  const StudentInsight({
    this.id = '',
    required this.studentName,
    required this.specialization,
    required this.shortInsight,
    required this.fullInsight,
    this.isPublished = false,
    this.isFeatured = false,
    this.createdAt,
  });

  factory StudentInsight.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data() ?? <String, dynamic>{};
    final rawCreatedAt = data['createdAt'];

    DateTime? createdAt;
    if (rawCreatedAt is Timestamp) {
      createdAt = rawCreatedAt.toDate();
    } else if (rawCreatedAt is DateTime) {
      createdAt = rawCreatedAt;
    }

    return StudentInsight(
      id: document.id,
      studentName: (data['studentName'] ?? '').toString(),
      specialization: _normalizeSpecialization((data['specialization'] ?? '').toString()),
      shortInsight: (data['shortInsight'] ?? '').toString(),
      fullInsight: (data['fullInsight'] ?? '').toString(),
      isPublished: data['isPublished'] == true,
      isFeatured: data['isFeatured'] == true,
      createdAt: createdAt,
    );
  }

  static String _normalizeSpecialization(String value) {
    if (value == 'Mobile Development') return 'Mobile App Development';
    return value;
  }

  Map<String, dynamic> toFirestore() {
    return {
      'studentName': studentName.trim(),
      'specialization': specialization,
      'shortInsight': shortInsight.trim(),
      'fullInsight': fullInsight.trim(),
      'isPublished': isPublished,
      'isFeatured': isFeatured,
    };
  }
}
