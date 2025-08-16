import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../models/task.dart';

enum TaskFilter { all, completed, pending }

class TaskViewModel extends ChangeNotifier {
  List<Task> _tasks = [];
  List<Task> get tasks => _filteredTasks();

  TaskFilter _filter = TaskFilter.all;
  TaskFilter get filter => _filter;

  TaskViewModel() {
    fetchTasks();
  }

  void setFilter(TaskFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  List<Task> _filteredTasks() {
    switch (_filter) {
      case TaskFilter.completed:
        return _tasks.where((t) => t.isCompleted).toList();
      case TaskFilter.pending:
        return _tasks.where((t) => !t.isCompleted).toList();
      default:
        return _tasks;
    }
  }

  Future<void> fetchTasks() async {
    _tasks = await DatabaseHelper().getTasks();
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    await DatabaseHelper().insertTask(task);
    await fetchTasks();
  }

  Future<void> updateTask(Task task) async {
    await DatabaseHelper().updateTask(task);
    await fetchTasks();
  }

  Future<void> deleteTask(int id) async {
    await DatabaseHelper().deleteTask(id);
    await fetchTasks();
  }
}
