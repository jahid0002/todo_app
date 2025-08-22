import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:todo_app/features/domain/entities/task_entities.dart';
import 'package:todo_app/features/presentation/bloc/task_bloc.dart';
import 'package:todo_app/features/presentation/bloc/task_event.dart';

class TaskEditPage extends StatefulWidget {
  final Task task;

  const TaskEditPage({super.key, required this.task});

  @override
  State<TaskEditPage> createState() => _TaskEditPageState();
}

class _TaskEditPageState extends State<TaskEditPage> {
  late TextEditingController _titleController;
  late TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descController = TextEditingController(text: widget.task.title);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Task")),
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
                  final task = Task(
                    id: widget.task.id,
                    title: _titleController.text,
                    description: _descController.text,
                    isCompleted: widget.task.isCompleted,
                  );

                  context.read<TaskBloc>().add(EditTask(task));
                  context.pop(context);
                }
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
