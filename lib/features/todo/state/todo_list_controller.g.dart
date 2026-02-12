// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// This Controller contains all our todos whether deleted or not

@ProviderFor(TodoListController)
final todoListControllerProvider = TodoListControllerProvider._();

/// This Controller contains all our todos whether deleted or not
final class TodoListControllerProvider
    extends $AsyncNotifierProvider<TodoListController, List<Todo>> {
  /// This Controller contains all our todos whether deleted or not
  TodoListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoListControllerHash();

  @$internal
  @override
  TodoListController create() => TodoListController();
}

String _$todoListControllerHash() =>
    r'743a03365e796b28c79ac442bd53c418cc2e92f3';

/// This Controller contains all our todos whether deleted or not

abstract class _$TodoListController extends $AsyncNotifier<List<Todo>> {
  FutureOr<List<Todo>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Todo>>, List<Todo>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Todo>>, List<Todo>>,
              AsyncValue<List<Todo>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
