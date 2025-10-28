import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:todos_clean/features/todos/domain/entities/todo.dart';
import 'package:todos_clean/features/todos/domain/usecases/fetch_todos_usecase.dart';

part 'todos_state.dart';
part 'todos_event.dart';
part 'todos_bloc.freezed.dart';

@lazySingleton
class TodosBloc extends Bloc<TodosEvent, TodosState> {
  TodosBloc(this._fetchTodosUsecase) : super(TodosState.loading()) {
    on<TodosEvent>(
      (event, emit) => switch (event) {
        LoadTodosEvent() => _onLoad(event, emit),
      },
    );
    add(LoadTodosEvent());
  }

  final FetchTodosUsecase _fetchTodosUsecase;

  void _onLoad(TodosEvent event, Emitter<TodosState> emit) async {
    emit(Loading());
    final result = await _fetchTodosUsecase();
    // result.fold(
    //   (failure) => emit(Error(failure.message)),
    //   (data) => emit(Loaded(data)),
    // );
    emit(result.fold((failure) => Error(failure), (data) => Loaded(data)));
  }
}
