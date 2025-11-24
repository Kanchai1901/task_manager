// lib/task.dart
class Task {
  final String id;
  String title;
  String description;
  DateTime? dueDate;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.dueDate,
    this.isCompleted = false,
  });

  void complete() {
    isCompleted = true;
  }

  bool isOverdue() {
    if (dueDate == null) return false;
    return DateTime.now().isAfter(dueDate!);
  }

  @override
  String toString() {
    final status = isCompleted ? "Completed" : "Pending";
    final due = dueDate != null
        ? "Due: ${dueDate!.toLocal().toString().split(' ')[0]}"
        : "No due date";
    return '[$id] $title ($status) - $due';
  }

  // Convert to Map -> JSON
  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "dueDate": dueDate?.toIso8601String(),
    "isCompleted": isCompleted,
  };

  // Create Task from JSON
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] ?? '',
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}
