class Todo {
  Todo(
    this.text, {
    this.done = false,
    this.deleted = false,
    DateTime? creationDateTime,
  }) : creationDateTime = creationDateTime ?? DateTime.now();

  final String text;

  final bool done;

  final bool deleted;

  /// Is unnecessary ion the end since the list is saved while containing all the todos in the order they were added
  /// To organize them by date/time of creation, we simply need to reverse the list or not!
  final DateTime creationDateTime;

  Todo toggle() {
    return Todo(
      text,
      done: !done,
      deleted: deleted,
      creationDateTime: creationDateTime,
    );
  }

  Todo toggleDeleted() {
    return Todo(
      text,
      done: done,
      deleted: !deleted,
      creationDateTime: creationDateTime,
    );
  }
}
