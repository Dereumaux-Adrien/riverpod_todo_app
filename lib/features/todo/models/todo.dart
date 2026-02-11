class Todo {
  Todo(this.text, {this.done = false});

  final String text;

  bool done;

  Todo toggle() {
    return Todo(text, done: !done);
  }
}
