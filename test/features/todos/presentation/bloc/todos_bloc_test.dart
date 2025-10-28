import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
// import 'package:todos_clean/core/errors/failure.dart';
import 'package:todos_clean/core/util/fp.dart';
import 'package:todos_clean/features/todos/domain/entities/todo.dart';
import 'package:todos_clean/features/todos/domain/usecases/fetch_todos_usecase.dart';
import 'package:todos_clean/features/todos/presentation/bloc/todos_bloc.dart';

class MockFetchTodosUsecase extends Mock implements FetchTodosUsecase {}

void main() {
  // late TodosBloc todosBloc;
  late FetchTodosUsecase mockUsecase;

  setUp(() {
    mockUsecase = MockFetchTodosUsecase();
    // todosBloc = TodosBloc(mockUsecase);
  });

  tearDown(() {
    // todosBloc.close();
  });

  blocTest<TodosBloc, TodosState>(
    'should emit [loading, loaded] when data is fetched successfully',
    build: () {
      final todoList = [
        Todo(id: 1, userId: 1, title: 'test', completed: false)
      ];
      when(() => mockUsecase()).thenAnswer((_) async => Success(todoList));
      return TodosBloc(mockUsecase);
    },
    expect: () => [
      TodosState.loading(),
      TodosState.loaded(
          [Todo(id: 1, userId: 1, title: 'test', completed: false)])
    ],
    verify: (bloc) => verify(() => mockUsecase()),
  );

  blocTest<TodosBloc, TodosState>(
    'should emit [loading, error] when fetching data fails',
    build: () {
      when(() => mockUsecase())
          .thenAnswer((_) async => Failure('Exception: Failed to fetch data'));
      return TodosBloc(mockUsecase);
    },
    expect: () => [
      TodosState.loading(),
      TodosState.error('Exception: Failed to fetch data')
    ],
  );
}
