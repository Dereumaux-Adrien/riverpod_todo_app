import 'package:fast_start_new_project/features/todo/models/todo.dart';
import 'package:fast_start_new_project/features/todo/state/todo_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TodoListTile extends ConsumerWidget {
  const TodoListTile({
    required this.todo,
    required this.index,
    super.key,
  });

  final Todo todo;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      title: Text(
        todo.text,
        style: TextStyle(decoration: todo.done ? TextDecoration.lineThrough : null),
      ),
      leading: Checkbox(
        value: todo.done,
        onChanged: (_) => ref.read(todoListControllerProvider.notifier).toggleTodo(todo),
      ),
      trailing: IconButton(
        icon: Icon(todo.deleted ? Icons.restore_from_trash : Icons.delete),
        onPressed: () => ref.read(todoListControllerProvider.notifier).toggleDeletedTodo(todo),
      ),
    );
  }
}
