// lib/src/features/todo/data/datasources/task_local_datasource.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/features/data/models/task_model.dart';
import 'dart:convert';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getTasks();
  Future<void> saveTasks(List<TaskModel> tasks);

  Future<void> deleteTask(String taskID);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final SharedPreferences prefs;
  static const _key = "TASKS";

  TaskLocalDataSourceImpl({required this.prefs});

  @override
  Future<List<TaskModel>> getTasks() async {
    final jsonString = prefs.getString(_key);
    if (jsonString != null) {
      final decoded = json.decode(jsonString) as List;
      return decoded.map((e) => TaskModel.fromJson(e)).toList();
    }
    return [];
  }

  @override
  Future<void> saveTasks(List<TaskModel> tasks) async {
    final jsonString = json.encode(tasks.map((task) => task.toJson()).toList());
    await prefs.setString(_key, jsonString);
  }

  @override
  Future<void> deleteTask(String taskID) async {
    final tasks = await getTasks();

    int index = tasks.indexWhere((task) => task.id == taskID);
    if (index != -1) {
      tasks.removeAt(index);
      await saveTasks(tasks); // update storage
    } else {
      // task পাওয়া যায়নি, error handle করো
      debugPrint("Task not found with id: $taskID");
    }
    await saveTasks(tasks);
  }
}
