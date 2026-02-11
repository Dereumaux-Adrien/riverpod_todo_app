import 'package:fast_start_new_project/features/todo/models/todo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_list_controller.g.dart';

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

  Future<void> toggleTodo(int index) async {
    final list = state.requireValue;
    list[index] = list[index].toggle();
    state = AsyncValue.data([...list]);
  }

  Future<void> removeTodo(int index) async {
    final list = state.requireValue;
    list[index] = list.removeAt(index);
    state = AsyncValue.data([...list]);
  }
}
