import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/features/domain/entities/task_entities.dart';
import 'package:todo_app/features/presentation/bloc/task_bloc.dart';
import 'package:todo_app/features/presentation/bloc/task_event.dart';

class TaskAddPage extends StatefulWidget {
  const TaskAddPage({super.key});

  @override
  State<TaskAddPage> createState() => _TaskAddPageState();
}

class _TaskAddPageState extends State<TaskAddPage> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_titleController.text.isNotEmpty) {
                  Task task = Task(
                    title: _titleController.text,
                    description: _descController.text,
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    isCompleted: false,
                  );

                  context.read<TaskBloc>().add(AddNewTask(task));
                  context.pop();
                }
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
