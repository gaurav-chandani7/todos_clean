import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todos_clean/core/util/fp.dart';
import 'package:todos_clean/features/todos/data/repositories/todos_repository_impl.dart';
import 'package:todos_clean/features/todos/domain/entities/todo.dart';
import 'package:todos_clean/features/todos/domain/repositories/todos_repository.dart';
import 'package:todos_clean/features/todos/domain/usecases/fetch_todos_usecase.dart';

class MockTodosRepository extends Mock implements TodosRepositoryImpl {}

void main() {
  late FetchTodosUsecase fetchTodosUsecase;
  late TodosRepository mockRepository;

  setUp(() {
    mockRepository = MockTodosRepository();
    fetchTodosUsecase = FetchTodosUsecase(mockRepository);
  });

  test("should get data from repository", () async {
    final tTodos = [Todo(id: 1, userId: 1, title: "Test", completed: false)];
    when(() => mockRepository.getTodoList())
        .thenAnswer((_) async => Success(tTodos));

    final result = await fetchTodosUsecase();

    expect(result.toNullable(), isA<List<Todo>>());
    expect(result.toNullable(), hasLength(1));
    verify(() => mockRepository.getTodoList());
    verifyNoMoreInteractions(mockRepository);
  });
}
