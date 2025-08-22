// lib/src/features/todo/domain/repositories/task_repository.dart

import 'package:todo_app/features/domain/entities/task_entities.dart';

abstract class TaskRepository {
  Future<List<Task>> getTasks();
  Future<void> saveTasks(List<Task> tasks);
  Future<void> deleteTask(String taskID);
}
