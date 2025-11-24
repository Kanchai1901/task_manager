import 'package:task_manager/task_manager.dart';
import 'package:task_manager/task.dart';
import 'package:test/test.dart';

void main() {
  test('calculate returns 42', () {
    expect(calculate(), equals(42));
  });

  test('countTasksByDueDate groups correctly', () {
    final manager = TaskManager();
    manager.addTask(Task(id: '1', title: 'No due'));
    manager.addTask(Task(id: '2', title: 'Today', dueDate: DateTime.now()));
    manager.addTask(Task(id: '3', title: 'Today 2', dueDate: DateTime.now()));
    manager.addTask(
      Task(
        id: '4',
        title: 'Completed',
        dueDate: DateTime.now(),
        isCompleted: true,
      ),
    );

    final counts = manager.countTasksByDueDate();
    // Should exclude completed by default
    expect(counts['No due date'], equals(1));
    final todayKey = DateTime.now().toIso8601String().split('T')[0];
    expect(counts[todayKey], equals(2));

    final all = manager.countTasksByDueDate(includeCompleted: true);
    expect(all[todayKey], equals(3));
  });
}
