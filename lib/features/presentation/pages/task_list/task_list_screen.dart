import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/core/routes/app_routes.dart';
import 'package:todo_app/features/presentation/bloc/task_bloc.dart';
import 'package:todo_app/features/presentation/bloc/task_event.dart';
import 'package:todo_app/features/presentation/bloc/task_state.dart';

class TaskListPage extends StatelessWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Tasks")),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TaskLoaded) {
            if (state.tasks.isEmpty) {
              return const Center(child: Text("No tasks yet"));
            }
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return ListTile(
                  leading: GestureDetector(
                    onTap: () {
                      context.read<TaskBloc>().add(DeleteTaskEvent(task.id));
                    },

                    child: const Icon(Icons.delete),
                  ),

                  title: Text(task.title),
                  subtitle: Text(task.title),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      context.pushNamed(
                        AppRouter.editTask,
                        extra: task,
                        pathParameters: {"id": task.id},
                      );
                    },
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text("Something went wrong"));
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(AppRouter.addTask);
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (_) => const TaskAddPage()),
          // );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
