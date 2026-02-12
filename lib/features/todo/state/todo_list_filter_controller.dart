import 'package:fast_start_new_project/features/todo/models/filter_option.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_list_filter_controller.g.dart';

@riverpod
class TodoListFilterController extends _$TodoListFilterController {
  @override
  FilterOption build() {
    return FilterOption.all;
  }

  void updateFilter(FilterOption? newFilter) => state = newFilter ?? FilterOption.all;
}
