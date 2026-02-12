import 'package:fast_start_new_project/features/todo/models/todo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_list_controller.g.dart';

/// This Controller contains all our todos whether deleted or not
@riverpod
class TodoListController extends _$TodoListController {
  @override
  Future<List<Todo>> build() async {
    return [];
  }

  Future<void> addTodo(String text) async {
    state = AsyncValue.data([
      ...(state.requireValue),
      Todo(text.trim()),
    ]);
  }

  Future<void> toggleTodo(Todo todo) async {
    final list = state.requireValue;
    final index = list.indexOf(todo);
    list[index] = list[index].toggle();
    state = AsyncValue.data([...list]);
  }

  Future<void> toggleDeletedTodo(Todo todo) async {
    final list = state.requireValue;
    final index = list.indexOf(todo);
    list[index] = list[index].toggleDeleted();
    state = AsyncValue.data([...list]);
  }
}
