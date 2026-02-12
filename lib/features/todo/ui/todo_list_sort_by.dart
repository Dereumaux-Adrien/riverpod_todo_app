import 'package:fast_start_new_project/features/todo/models/sort_by_option.dart';
import 'package:fast_start_new_project/features/todo/state/todo_list_sort_by_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TodoListSortBy extends ConsumerWidget {
  const TodoListSortBy({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedValue = ref.watch(todoListSortByControllerProvider);

    return TextButton(
      onPressed: () => ref.read(todoListSortByControllerProvider.notifier).updateSortBy(selectedValue.next()),
      child: Row(
        children: [
          Text(selectedValue.sortByText),
          const Icon(Icons.sort),
        ],
      ),
    );
  }
}
