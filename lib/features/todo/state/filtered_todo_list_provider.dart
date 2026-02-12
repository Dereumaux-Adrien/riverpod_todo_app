import 'package:fast_start_new_project/features/todo/models/filter_option.dart';
import 'package:fast_start_new_project/features/todo/models/sort_by_option.dart';
import 'package:fast_start_new_project/features/todo/models/todo.dart';
import 'package:fast_start_new_project/features/todo/state/todo_list_controller.dart';
import 'package:fast_start_new_project/features/todo/state/todo_list_filter_controller.dart';
import 'package:fast_start_new_project/features/todo/state/todo_list_sort_by_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filtered_todo_list_provider.g.dart';

@riverpod
Future<List<Todo>> filteredTodoList(Ref ref) async {
  final fullList = await ref.watch(todoListControllerProvider.future);
  final filter = ref.watch(todoListFilterControllerProvider);
  final sortBy = ref.watch(todoListSortByControllerProvider);
  return sortBy.sortList(filter.filterList(fullList));
}
