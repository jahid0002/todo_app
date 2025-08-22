// lib/src/features/todo/data/repositories/task_repository_impl.dart

import 'package:todo_app/features/data/datasources/local/task_local_datasource.dart';
import 'package:todo_app/features/domain/entities/task_entities.dart';

import '../../domain/repositories/task_repository.dart';

import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Task>> getTasks() async {
    return await localDataSource.getTasks();
  }

  @override
  Future<void> saveTasks(List<Task> tasks) async {
    final taskModels =
        tasks
            .map(
              (t) => TaskModel(
                id: t.id,
                title: t.title,
                description: t.description,
                isCompleted: t.isCompleted,
              ),
            )
            .toList();

    await localDataSource.saveTasks(taskModels);
  }

  @override
  Future<void> deleteTask(String taskID) async {
    return await localDataSource.deleteTask(taskID);
  }
}
