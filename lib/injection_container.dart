import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/features/data/datasources/local/task_local_datasource.dart';
import 'package:todo_app/features/data/repositories/task_repository_impl.dart';
import 'package:todo_app/features/domain/repositories/task_repository.dart';
import 'package:todo_app/features/domain/usecases/add_task.dart';
import 'package:todo_app/features/domain/usecases/delete_task.dart';
import 'package:todo_app/features/domain/usecases/get_task.dart';
import 'package:todo_app/features/domain/usecases/update_task.dart';
import 'package:todo_app/features/presentation/bloc/task_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Bloc
  sl.registerFactory(
    () => TaskBloc(
      addTask: sl(),
      getTasks: sl(),
      updateTask: sl(),
      deleteTask: sl(),
    ),
  );

  //! Use cases
  sl.registerLazySingleton(() => AddTask(sl()));
  sl.registerLazySingleton(() => GetTasks(sl()));
  sl.registerLazySingleton(() => UpdateTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));

  //! Repository
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(localDataSource: sl()),
  );

  //! Data sources
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(prefs: prefs),
  );
}
