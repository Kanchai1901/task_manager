// bin/task_manager.dart
import '../lib/task.dart';
import '../lib/task_manager.dart';
import '../lib/storage.dart';

Future<void> main(List<String> arguments) async {
  final manager = TaskManager();
  final storage = TaskStorage("tasks.json");

  print("=== Task Manager CLI (Improved Version) ===\n");

  // Load tasks
  final loadedTasks = await storage.loadTasks();
  for (var t in loadedTasks) {
    manager.addTask(t);
  }

  print("Loaded ${loadedTasks.length} tasks.\n");

  // -------- Add Task Example --------
  manager.addTask(Task(id: "1", title: "Learn Dart"));
  manager.addTask(Task(id: "2", title: "Build Flutter App"));

  // -------- Update Task Example --------
  manager.updateTask(
    "1",
    description: "Study variables & null safety",
    isCompleted: false,
  );

  // -------- Search by Title Example --------
  print("Searching for task with keyword: 'flutter'");
  final found = manager.findTaskByTitle("flutter");
  found.forEach(print);

  // -------- Remove Task Example --------
  final removed = manager.removeTask("2");
  print("Task ID 2 removed: $removed\n");

  // -------- Display All Tasks --------
  print("=== All Tasks ===");
  for (var task in manager.getAllTasks()) {
    print(task);
  }

  // -------- Save Tasks to File --------
  print("\nSaving tasks...");
  await storage.saveTasks(manager.getAllTasks());

  print("\nDone!");
}
