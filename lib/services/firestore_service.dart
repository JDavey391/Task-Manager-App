import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get current user's tasks (real-time)
  Stream<QuerySnapshot> getTasks() {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return _db
        .collection('tasks')
        .where('uid', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // Create task
  Future<void> addTask(String title, String description) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    await _db.collection('tasks').add({
      'title': title,
      'description': description,
      'isDone': false,
      'uid': uid,
      'createdAt': Timestamp.now(),
    });
  }

  // Update task
  Future<void> updateTask(String docId, String title, String description) async {
    await _db.collection('tasks').doc(docId).update({
      'title': title,
      'description': description,
    });
  }

  // Toggle done/undone
  Future<void> toggleTask(String docId, bool currentStatus) async {
    await _db.collection('tasks').doc(docId).update({
      'isDone': !currentStatus,
    });
  }

  // Delete task
  Future<void> deleteTask(String docId) async {
    await _db.collection('tasks').doc(docId).delete();
  }
}