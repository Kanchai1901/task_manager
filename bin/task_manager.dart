// bin/task_manager.dart
import 'dart:io';

import '../lib/task.dart';
import '../lib/task_manager.dart';
import '../lib/storage.dart';

String _readLine([String? prompt]) {
  if (prompt != null) stdout.write(prompt);
  return stdin.readLineSync() ?? '';
}

void _printMenu() {
  print('''
=== Task Manager (Menu) ===
1) Add task
2) Search tasks
3) Update task
4) Remove task
5) List all tasks
6) Count by due date
7) Save and exit
8) Exit without saving
''');
}

Future<void> main(List<String> arguments) async {
  final manager = TaskManager();
  final storage = TaskStorage('tasks.json');

  // Load existing tasks
  final loaded = await storage.loadTasks();
  for (var t in loaded) manager.addTask(t);
  print('Loaded ${loaded.length} tasks.');

  var shouldSave = false;

  while (true) {
    _printMenu();
    final choice = _readLine('Select option: ').trim();

    if (choice == '1') {
      final id = _readLine('ID: ').trim();
      final title = _readLine('Title: ').trim();
      final desc = _readLine('Description (optional): ').trim();
      final dueStr = _readLine('Due date (YYYY-MM-DD) or empty: ').trim();
      final due = dueStr.isEmpty ? null : DateTime.tryParse(dueStr);
      final completedStr = _readLine('Completed? (y/N): ').trim().toLowerCase();
      final completed = completedStr == 'y' || completedStr == 'yes';

      final added = manager.addTask(Task(
        id: id,
        title: title,
        description: desc,
        dueDate: due,
        isCompleted: completed,
      ));
      print(added ? 'Task added.' : 'Task with this ID already exists.');
      shouldSave = true;

    } else if (choice == '2') {
      final keyword = _readLine('Search keyword: ').trim();
      final results = manager.findTaskByTitle(keyword);
      if (results.isEmpty) {
        print('No tasks found.');
      } else {
        for (var t in results) print(t);
      }

    } else if (choice == '3') {
      final id = _readLine('Task ID to update: ').trim();
      final title = _readLine('New title (leave empty to keep): ').trim();
      final desc = _readLine('New description (leave empty to keep): ').trim();
      final dueStr = _readLine('New due date (YYYY-MM-DD) or empty: ').trim();
      final completedStr = _readLine('Completed? (true/false/empty): ').trim();
      final due = dueStr.isEmpty ? null : DateTime.tryParse(dueStr);
      final isCompleted = completedStr.isEmpty
          ? null
          : (completedStr.toLowerCase() == 'true');

      final ok = manager.updateTask(id,
          title: title.isEmpty ? null : title,
          description: desc.isEmpty ? null : desc,
          dueDate: due,
          isCompleted: isCompleted);
      print(ok ? 'Task updated.' : 'Task not found.');
      if (ok) shouldSave = true;

    } else if (choice == '4') {
      final id = _readLine('Task ID to remove: ').trim();
      final ok = manager.removeTask(id);
      print(ok ? 'Task removed.' : 'Task not found.');
      if (ok) shouldSave = true;

    } else if (choice == '5') {
      final tasks = manager.getAllTasks();
      if (tasks.isEmpty) print('No tasks.');
      for (var t in tasks) print(t);

    } else if (choice == '6') {
      final counts = manager.countTasksByDueDate();
      if (counts.isEmpty) print('No tasks to count.');
      counts.forEach((k, v) => print('$k: $v'));

    } else if (choice == '7') {
      await storage.saveTasks(manager.getAllTasks());
      print('Saved. Exiting.');
      break;

    } else if (choice == '8') {
      if (shouldSave) {
        final confirm = _readLine('Discard changes? (y/N): ').trim();
        if (confirm.toLowerCase() == 'y' || confirm.toLowerCase() == 'yes') {
          print('Discarding changes. Exiting.');
          break;
        }
      } else {
        print('Exiting.');
        break;
      }

    } else {
      print('Unknown option.');
    }

    print('');
  }
}
