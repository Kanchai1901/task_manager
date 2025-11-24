// lib/task_manager.dart
import 'task.dart';

class TaskManager {
  final List<Task> _tasks = [];

  // Add a new task. Returns false if ID already exists.
  bool addTask(Task task) {
    if (_tasks.any((t) => t.id == task.id)) return false;
    _tasks.add(task);
    return true;
  }

  // Update task fields by id. Returns false if not found.
  bool updateTask(
    String id, {
    String? title,
    String? description,
    DateTime? dueDate,
    bool? isCompleted,
  }) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return false;

    final task = _tasks[index];
    if (title != null) task.title = title;
    if (description != null) task.description = description;
    if (dueDate != null) task.dueDate = dueDate;
    if (isCompleted != null) task.isCompleted = isCompleted;

    return true;
  }

  // Find by title
  List<Task> findTaskByTitle(String keyword) {
    return _tasks
        .where((t) => t.title.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  // Remove task by id. Returns true if removed.
  bool removeTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return false;
    _tasks.removeAt(index);
    return true;
  }

  // Getter for external access
  List<Task> get allTasks => List.unmodifiable(_tasks);

  // Backwards-compatible method name used by some callers
  List<Task> getAllTasks() => allTasks;

  // Count tasks by Due Date as a method on the manager
  Map<String, int> countTasksByDueDate({bool includeCompleted = false}) {
    final Map<String, int> counts = {};

    for (var task in _tasks) {
      if (!includeCompleted && task.isCompleted) continue;

      final key = task.dueDate != null
          ? task.dueDate!.toIso8601String().split('T')[0]
          : 'No due date';

      counts[key] = (counts[key] ?? 0) + 1;
    }

    return counts;
  }
}

// Helper kept for test scaffold
int calculate() => 42;
