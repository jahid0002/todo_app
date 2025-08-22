// lib/src/features/todo/domain/usecases/get_tasks.dart

import 'package:todo_app/features/domain/entities/task_entities.dart';

import '../repositories/task_repository.dart';

class GetTasks {
  final TaskRepository repository;

  GetTasks(this.repository);

  Future<List<Task>> call() async {
    return await repository.getTasks();
  }
}
