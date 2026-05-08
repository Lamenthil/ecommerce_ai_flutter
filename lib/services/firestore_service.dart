import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db;

  FirestoreService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get projects => _db.collection('projects');

  Stream<QuerySnapshot<Map<String, dynamic>>> userProjectsStream(String userId) {
    return projects
        .where('userId', isEqualTo: userId)
        .orderBy('updatedAt', descending: true)
        .snapshots();
  }

  Future<DocumentReference<Map<String, dynamic>>> createProject({
    required String userId,
    required String productName,
    required String category,
    required String salesChannel,
    required double budget,
  }) {
    return projects.add({
      'userId': userId,
      'productName': productName,
      'category': category,
      'salesChannel': salesChannel,
      'budget': budget,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> touchProject(String projectId) {
    return projects.doc(projectId).set({'updatedAt': FieldValue.serverTimestamp()}, SetOptions(merge: true));
  }
}
