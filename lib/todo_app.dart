import 'package:fast_start_new_project/features/todo_home_page.dart';
import 'package:flutter/material.dart';

class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'ToDo App', home: TodoHomePage());
  }
}
