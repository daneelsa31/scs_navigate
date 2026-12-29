import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/student_insight.dart';

class StudentInsightService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _insights =>
      _firestore.collection('student_insights');

  Stream<List<StudentInsight>> getPublishedInsights({
    String? specialization,
  }) {
    return _insights
        .where('isPublished', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      final insights = snapshot.docs
          .map(StudentInsight.fromFirestore)
          .where((insight) =>
              specialization == null ||
              insight.specialization.toLowerCase() ==
                  specialization.toLowerCase())
          .toList();

      insights.sort((a, b) {
        final aDate = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bDate = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bDate.compareTo(aDate);
      });

      return insights;
    });
  }

  Stream<List<StudentInsight>> getFeaturedInsights() {
    return _insights
        .where('isPublished', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      final insights = snapshot.docs
          .map(StudentInsight.fromFirestore)
          .toList();
      final selected = <StudentInsight>[];
      const defaults = {
        'Web Development': 'Shan',
        'Mobile App Development': 'Karen Angco',
        'Cybersecurity': 'Adrian',
      };

      for (final specialization in defaults.keys) {
        final featured = insights.where((item) =>
            item.specialization.toLowerCase() == specialization.toLowerCase() &&
            item.isFeatured);
        if (featured.isNotEmpty) {
          selected.add(featured.first);
          continue;
        }

        // Keep the previously selected GUIDE highlights visible until the
        // admin explicitly assigns featured status in Firestore.
        final preferredName = defaults[specialization]!.toLowerCase();
        final fallback = insights.where((item) =>
            item.specialization.toLowerCase() == specialization.toLowerCase() &&
            item.studentName.toLowerCase().contains(preferredName));
        if (fallback.isNotEmpty) selected.add(fallback.first);
      }
      return selected;
    });
  }

  Future<void> setFeatured(StudentInsight insight, bool featured) async {
    if (featured && !insight.isPublished) {
      throw StateError('Only published insights can be featured.');
    }

    final snapshot = await _insights.get();
    final batch = _firestore.batch();

    // Clear the current featured insight for this specialization first.
    for (final doc in snapshot.docs) {
      final existing = StudentInsight.fromFirestore(doc);
      if (existing.specialization.toLowerCase() ==
          insight.specialization.toLowerCase() && existing.isFeatured) {
        batch.update(doc.reference, {'isFeatured': false});
      }
    }

    batch.update(_insights.doc(insight.id), {'isFeatured': featured});
    await batch.commit();
  }

  Stream<List<StudentInsight>> getAllInsights() {
    return _insights.snapshots().map((snapshot) {
      final insights = snapshot.docs
          .map(StudentInsight.fromFirestore)
          .toList();

      insights.sort((a, b) {
        final aDate = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bDate = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bDate.compareTo(aDate);
      });

      return insights;
    });
  }

  Future<void> addInsight(StudentInsight insight) async {
    final data = insight.toFirestore();
    data['createdAt'] = FieldValue.serverTimestamp();
    await _insights.add(data);
  }

  Future<void> updateInsight(StudentInsight insight) async {
    final data = insight.toFirestore();
    data.remove('isFeatured'); // Editing an insight must not clear its featured status.
    await _insights.doc(insight.id).update(data);
  }

  Future<void> setPublished(String id, bool published) async {
    await _insights.doc(id).update({
      'isPublished': published,
      if (!published) 'isFeatured': false,
    });
  }

  Future<void> deleteInsight(String id) async {
    await _insights.doc(id).delete();
  }
}
