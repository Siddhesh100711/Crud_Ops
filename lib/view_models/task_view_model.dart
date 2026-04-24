import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';

final tasksStreamProvider = StreamProvider<List<TaskModel>>((ref) {
  final taskService = ref.watch(taskServiceProvider);
  return taskService.getTasksStream();
});

final taskViewModelProvider = NotifierProvider<TaskViewModel, void>(() {
  return TaskViewModel();
});

class TaskViewModel extends Notifier<void> {
  @override
  void build() {}

  Future<void> addTask(String title, String description) async {
    final taskService = ref.read(taskServiceProvider);
    final task = TaskModel(
      id: '',
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );
    await taskService.createTask(task);
  }

  Future<void> updateTask(TaskModel task) async {
    final taskService = ref.read(taskServiceProvider);
    await taskService.updateTask(task);
  }

  Future<void> toggleTaskCompletion(TaskModel task) async {
    final taskService = ref.read(taskServiceProvider);
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
    await taskService.updateTask(updatedTask);
  }

  Future<void> deleteTask(String id) async {
    final taskService = ref.read(taskServiceProvider);
    await taskService.deleteTask(id);
  }
}
