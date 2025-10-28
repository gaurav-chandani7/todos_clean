part of 'todos_bloc.dart';

@freezed
sealed class TodosState with _$TodosState{
  const factory TodosState.loading() = Loading;
  const factory TodosState.loaded(List<Todo> data) = Loaded;
  const factory TodosState.error(String message) = Error;
}
