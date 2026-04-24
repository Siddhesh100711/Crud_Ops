import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final taskServiceProvider = Provider((ref) => TaskService(FirebaseFirestore.instance));

class TaskService {
  final FirebaseFirestore _firestore;
  TaskService(this._firestore);

  CollectionReference get _tasksCollection => _firestore.collection('tasks');

  // Create
  Future<void> createTask(TaskModel task) async {
    await _tasksCollection.add(task.toJson());
  }

  // Read Stream
  Stream<List<TaskModel>> getTasksStream() {
    return _tasksCollection.orderBy('createdAt', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return TaskModel.fromJson(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Update
  Future<void> updateTask(TaskModel task) async {
    await _tasksCollection.doc(task.id).update(task.toJson());
  }

  // Delete
  Future<void> deleteTask(String id) async {
    await _tasksCollection.doc(id).delete();
  }
}
