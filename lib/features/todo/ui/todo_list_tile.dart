import 'package:fast_start_new_project/features/todo/models/todo.dart';
import 'package:fast_start_new_project/features/todo/state/todo_list_controller.dart';
import 'package:flutter/material.dart';

class TodoListTile extends StatelessWidget {
  const TodoListTile({
    required this.todo,
    required this.index,
    super.key,
  });

  final Todo todo;
  final int index;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        todo.text,
        style: TextStyle(decoration: todo.done ? TextDecoration.lineThrough : null),
      ),

      leading: Checkbox(
        value: todo.done,
        onChanged: (_) => todoListControllerSingleton.toggleTodo(index),
      ),

      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () => todoListControllerSingleton.removeTodo(index),
      ),
    );
  }
}
