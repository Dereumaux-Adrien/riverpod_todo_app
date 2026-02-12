import 'package:fast_start_new_project/features/todo/models/todo.dart';

enum FilterOption {
  /// Contains all completed and non completed todos as long as they are not deleted
  all('Alle'),

  /// Contains all non completed todos as long as they are not deleted
  notCompleted('Nicht erledigte'),

  /// Contains all completed todos as long as they are not deleted
  completed('Erledigte'),

  /// Contains all deleted todos whether completed or non completed
  deleted('Gelöschte')
  ;

  const FilterOption(this.filterText);

  final String filterText;
}

extension FilterOptionExtension on FilterOption {
  List<Todo> filterList(List<Todo> target) {
    return switch (this) {
      FilterOption.all => target.where((todo) => !todo.deleted).toList(),
      FilterOption.notCompleted => target.where((todo) => !todo.deleted && !todo.done).toList(),
      FilterOption.completed => target.where((todo) => !todo.deleted && todo.done).toList(),
      FilterOption.deleted => target.where((todo) => todo.deleted).toList(),
    };
  }
}
