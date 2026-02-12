// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_list_sort_by_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TodoListSortByController)
final todoListSortByControllerProvider = TodoListSortByControllerProvider._();

final class TodoListSortByControllerProvider
    extends $NotifierProvider<TodoListSortByController, SortByOption> {
  TodoListSortByControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoListSortByControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoListSortByControllerHash();

  @$internal
  @override
  TodoListSortByController create() => TodoListSortByController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortByOption value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SortByOption>(value),
    );
  }
}

String _$todoListSortByControllerHash() =>
    r'662de0d13f668ab2064454f579f852f68f2af350';

abstract class _$TodoListSortByController extends $Notifier<SortByOption> {
  SortByOption build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<SortByOption, SortByOption>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortByOption, SortByOption>,
              SortByOption,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
