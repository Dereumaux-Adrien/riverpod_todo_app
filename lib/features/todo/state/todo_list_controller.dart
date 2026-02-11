import 'package:fast_start_new_project/features/todo/models/todo.dart';
import 'package:flutter/material.dart';

final todoListControllerSingleton = TodoListController();

class TodoListController with ChangeNotifier {
  final List<Todo> _todoList = [];

  List<Todo> get todoList => _todoList;

  Future<void> addTodo(String text) async {
    _todoList.add(Todo(text.trim()));
    notifyListeners();
  }

  Future<void> toggleTodo(int index) async {
    _todoList[index] = _todoList[index].toggle();
    notifyListeners();
  }

  Future<void> removeTodo(int index) async {
    _todoList.removeAt(index);
    notifyListeners();
  }
}
