import 'package:fast_start_new_project/features/todo/state/filtered_todo_list_provider.dart';
import 'package:fast_start_new_project/features/todo/ui/todo_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TodoListView extends ConsumerWidget {
  const TodoListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(filteredTodoListProvider);
    return state.when(
      data: (todoList) {
        return ListView.builder(
          itemCount: todoList.length,

          itemBuilder: (context, index) {
            final todo = todoList[index];

            return TodoListTile(todo: todo, index: index);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Text(e.toString()),
    );
  }
}
