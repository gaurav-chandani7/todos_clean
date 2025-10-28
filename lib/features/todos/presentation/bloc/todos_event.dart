part of 'todos_bloc.dart';

sealed class TodosEvent {
  const TodosEvent._();

  const factory TodosEvent.load() = LoadTodosEvent;
}

@visibleForTesting
class LoadTodosEvent extends TodosEvent {
  const LoadTodosEvent() : super._();
}
