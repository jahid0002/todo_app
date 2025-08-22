// lib/src/features/todo/presentation/bloc/task_event.dart

import '../../domain/entities/task_entities.dart';

abstract class TaskEvent {}

class LoadTasks extends TaskEvent {}

class AddNewTask extends TaskEvent {
  final Task task;
  AddNewTask(this.task);
}

class EditTask extends TaskEvent {
  final Task task;

  EditTask(this.task);
}

class DeleteTaskEvent extends TaskEvent {
  final String taskID;

  DeleteTaskEvent(this.taskID);
}
