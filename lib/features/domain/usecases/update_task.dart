import 'package:todo_app/features/domain/entities/task_entities.dart';
import 'package:todo_app/features/domain/repositories/task_repository.dart';

class UpdateTask {
  final TaskRepository repository;

  UpdateTask(this.repository);

  Future<void> call(Task task) async {
    final tasks = await repository.getTasks();

    final updatedTasks =
        tasks.map((t) {
          if (t.id == task.id) {
            return task;
          }
          return t;
        }).toList();

    await repository.saveTasks(updatedTasks);
  }
}
