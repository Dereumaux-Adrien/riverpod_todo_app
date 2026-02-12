import 'package:fast_start_new_project/features/todo/models/filter_option.dart';
import 'package:fast_start_new_project/features/todo/state/todo_list_filter_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TodoListFilter extends ConsumerWidget {
  const TodoListFilter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedValue = ref.watch(todoListFilterControllerProvider);
    return DropdownButton<FilterOption>(
      value: selectedValue,
      icon: const Icon(Icons.arrow_downward),
      elevation: 16,
      underline: Container(
        height: 2,
      ),
      onChanged: (FilterOption? value) {
        ref.read(todoListFilterControllerProvider.notifier).updateFilter(value);
      },
      items: FilterOption.values.map<DropdownMenuItem<FilterOption>>(
        (FilterOption value) {
          return DropdownMenuItem<FilterOption>(
            value: value,
            child: Text(value.filterText),
          );
        },
      ).toList(),
    );
  }
}
