// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filtered_todo_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(filteredTodoList)
final filteredTodoListProvider = FilteredTodoListProvider._();

final class FilteredTodoListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Todo>>,
          List<Todo>,
          FutureOr<List<Todo>>
        >
    with $FutureModifier<List<Todo>>, $FutureProvider<List<Todo>> {
  FilteredTodoListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredTodoListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredTodoListHash();

  @$internal
  @override
  $FutureProviderElement<List<Todo>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Todo>> create(Ref ref) {
    return filteredTodoList(ref);
  }
}

String _$filteredTodoListHash() => r'710a618cb573fb73ab3525fcc825cd2bd84de0d6';
