import 'package:go_router/go_router.dart';
import 'package:todo_app/features/domain/entities/task_entities.dart';
import 'package:todo_app/features/presentation/pages/task_add/task_add_page.dart';
import 'package:todo_app/features/presentation/pages/task_edit/task_edit_page.dart';
import 'package:todo_app/features/presentation/pages/task_list/task_list_screen.dart';

class AppRouter {
  static String taskList = '/';
  static String addTask = '/add';
  static String editTask = '/editTask';

  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: taskList,
        name: taskList,
        builder: (context, state) => const TaskListPage(),
      ),
      GoRoute(
        path: addTask,
        name: addTask,
        builder: (context, state) => const TaskAddPage(),
      ),
      GoRoute(
        path: '/edit/:id',
        name: editTask,
        builder: (context, state) {
          Task task = state.extra as Task;
          return TaskEditPage(task: task);
        },
      ),
    ],
  );
}
