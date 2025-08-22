// lib/src/features/todo/presentation/bloc/task_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/features/domain/usecases/add_task.dart';
import 'package:todo_app/features/domain/usecases/delete_task.dart';
import 'package:todo_app/features/domain/usecases/get_task.dart';
import 'package:todo_app/features/domain/usecases/update_task.dart';
import 'package:todo_app/features/presentation/bloc/task_state.dart';

import 'task_event.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final AddTask addTask;
  final GetTasks getTasks;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;

  TaskBloc({
    required this.addTask,
    required this.getTasks,
    required this.updateTask,
    required this.deleteTask,
  }) : super(TaskInitial()) {
    on<LoadTasks>((event, emit) async {
      emit(TaskLoading());
      final tasks = await getTasks();
      emit(TaskLoaded(tasks));
    });

    on<AddNewTask>((event, emit) async {
      if (state is TaskLoaded) {
        await addTask(event.task);
        final tasks = await getTasks();
        emit(TaskLoaded(tasks));
      }
    });

    on<EditTask>((event, emit) async {
      if (state is TaskLoaded) {
        await updateTask(event.task);
        final tasks = await getTasks();
        emit(TaskLoaded(tasks));
      }
    });

    on<DeleteTaskEvent>((event, emit) async {
      if (state is TaskLoaded) {
        await deleteTask(event.taskID);
        final tasks = await getTasks();
        emit(TaskLoaded(tasks));
      }
    });
  }
}
