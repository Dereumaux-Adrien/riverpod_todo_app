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
