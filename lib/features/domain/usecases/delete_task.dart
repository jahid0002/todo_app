import 'package:todo_app/features/domain/repositories/task_repository.dart';

class DeleteTask {
  final TaskRepository repository;
  DeleteTask(this.repository);

  Future<void> call(String taskID) async {
    return await repository.deleteTask(taskID);
  }
}
