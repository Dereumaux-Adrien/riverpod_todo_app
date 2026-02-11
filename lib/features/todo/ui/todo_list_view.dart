import 'package:fast_start_new_project/features/todo/state/todo_list_controller.dart';
import 'package:fast_start_new_project/features/todo/ui/todo_list_tile.dart';
import 'package:flutter/material.dart';

class TodoListView extends StatelessWidget {
  const TodoListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: todoListControllerSingleton,
      builder: (context, child) {
        final todoList = todoListControllerSingleton.todoList;
        return ListView.builder(
          itemCount: todoList.length,

          itemBuilder: (context, index) {
            final todo = todoList[index];

            return TodoListTile(
              todo: todo,
              index: index,
            );
          },
        );
      },
    );
  }
}
