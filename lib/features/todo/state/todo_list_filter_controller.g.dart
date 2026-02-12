// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_list_filter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TodoListFilterController)
final todoListFilterControllerProvider = TodoListFilterControllerProvider._();

final class TodoListFilterControllerProvider
    extends $NotifierProvider<TodoListFilterController, FilterOption> {
  TodoListFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoListFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoListFilterControllerHash();

  @$internal
  @override
  TodoListFilterController create() => TodoListFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FilterOption value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FilterOption>(value),
    );
  }
}

String _$todoListFilterControllerHash() =>
    r'6e80eb9355863147f405ddc909f5abfa5d3ed00e';

abstract class _$TodoListFilterController extends $Notifier<FilterOption> {
  FilterOption build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<FilterOption, FilterOption>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FilterOption, FilterOption>,
              FilterOption,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
