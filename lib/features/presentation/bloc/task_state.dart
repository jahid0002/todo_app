// lib/src/features/todo/presentation/bloc/task_state.dart

import 'package:todo_app/features/domain/entities/task_entities.dart';

abstract class TaskState {}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final List<Task> tasks;
  TaskLoaded(this.tasks);
}
