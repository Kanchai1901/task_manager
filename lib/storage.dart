// lib/storage.dart
import 'dart:convert';
import 'dart:io';
import 'task.dart';

class TaskStorage {
  final String filePath;

  TaskStorage(this.filePath);

  // ------- Save Tasks -------
  Future<void> saveTasks(List<Task> tasks) async {
    final file = File(filePath);
    final jsonList = tasks.map((task) => task.toJson()).toList();
    final jsonString = JsonEncoder.withIndent("  ").convert(jsonList);
    await file.writeAsString(jsonString);
    print("Saved ${tasks.length} tasks to $filePath");
  }

  // ------- Load Tasks -------
  Future<List<Task>> loadTasks() async {
    final file = File(filePath);

    if (!await file.exists()) {
      print("No tasks.json found → creating empty list");
      return [];
    }

    final content = await file.readAsString();
    final data = jsonDecode(content) as List<dynamic>;

    return data.map((json) => Task.fromJson(json)).toList();
  }
}
