import 'package:fast_start_new_project/features/todo/models/todo.dart';

enum SortByOption {
  oldestFirst('Älteste zuerst'),
  newestFirst('Neueste zuerst'),
  ;

  const SortByOption(this.sortByText);

  final String sortByText;
}

extension SortByOptionExtension on SortByOption {
  List<Todo> sortList(List<Todo> target) {
    return switch (this) {
      SortByOption.oldestFirst => target,
      SortByOption.newestFirst => target.reversed.toList(),
    };
  }

  SortByOption next() {
    return switch (this) {
      SortByOption.oldestFirst => SortByOption.newestFirst,
      SortByOption.newestFirst => SortByOption.oldestFirst,
    };
  }
}
