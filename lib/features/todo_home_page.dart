import 'package:fast_start_new_project/features/todo/state/todo_list_controller.dart';
import 'package:fast_start_new_project/features/todo/ui/todo_list_filter.dart';
import 'package:fast_start_new_project/features/todo/ui/todo_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TodoHomePage extends ConsumerWidget {
  TodoHomePage({super.key});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo App')),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(labelText: 'Neue Aufgabe'),
                    onSubmitted: (_) => ref.read(todoListControllerProvider.notifier).addTodo(_controller.text),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => ref.read(todoListControllerProvider.notifier).addTodo(_controller.text),
                ),
              ],
            ),
          ),
          const TodoListFilter(),
          const Expanded(
            child: TodoListView(),
          ),
        ],
      ),
    );
  }
}
