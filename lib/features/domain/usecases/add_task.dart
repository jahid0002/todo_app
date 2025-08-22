// lib/src/features/todo/domain/usecases/add_task.dart

import 'package:todo_app/features/domain/entities/task_entities.dart';

import '../repositories/task_repository.dart';

class AddTask {
  final TaskRepository repository;

  AddTask(this.repository);

  Future<void> call(Task task) async {
    final tasks = await repository.getTasks();
    final updatedTasks = [...tasks, task];
    await repository.saveTasks(updatedTasks);
  }
}
