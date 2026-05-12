import 'package:flutter/material.dart';
import '../models/todo.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum FilterStatus {
  all,
  active,
  done,
}

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  FilterStatus _filter = FilterStatus.all;

  int get totalTodos => _todos.length;

  int get activeTodos =>
      _todos.where((todo) => !todo.isDone).length;

  int get doneTodos =>
      _todos.where((todo) => todo.isDone).length;

  List<Todo> get todos {
    switch (_filter) {
      case FilterStatus.active:
        return _todos.where((todo) => !todo.isDone).toList();

      case FilterStatus.done:
        return _todos.where((todo) => todo.isDone).toList();

      case FilterStatus.all:
        return _todos;
    }
  }

  FilterStatus get filter => _filter;

  void setFilter(FilterStatus value) {
    _filter = value;
    notifyListeners();
  }

  void addTodo({
    required String title,
    required String description,
    required Color color,
  }) {
    if (title.trim().isEmpty) return;

    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      description: description,
      color: color,
    );

    _todos.add(todo);

    notifyListeners();
  }

  void toggleDone(int id) {
    final todo = _todos.firstWhere((todo) => todo.id == id);

    todo.isDone = !todo.isDone;

    notifyListeners();
  }

  void removeTodo(int id) {
    _todos.removeWhere((todo) => todo.id == id);

    notifyListeners();
  }

}