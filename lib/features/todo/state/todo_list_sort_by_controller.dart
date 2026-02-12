import 'package:fast_start_new_project/features/todo/models/sort_by_option.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_list_sort_by_controller.g.dart';

@riverpod
class TodoListSortByController extends _$TodoListSortByController {
  @override
  SortByOption build() {
    return SortByOption.oldestFirst;
  }

  void updateSortBy(SortByOption? newSortByOption) => state = newSortByOption ?? SortByOption.oldestFirst;
}
