import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todos_clean/core/util/fp.dart';
import 'package:todos_clean/features/todos/data/data_sources/remote_data_source.dart';
import 'package:todos_clean/features/todos/data/models/todo_model.dart';
import 'package:todos_clean/features/todos/data/repositories/todos_repository_impl.dart';
import 'package:todos_clean/features/todos/domain/repositories/todos_repository.dart';

class MockRemoteDataSource extends Mock implements RemoteDataSource {}

void main() {
  late TodosRepository repository;
  late RemoteDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockRemoteDataSource();
    repository = TodosRepositoryImpl(mockDataSource);
  });

  group('todos repository', () {
    test('return a Either Object in case of data', () async {
      // arrange
      when(
        () => mockDataSource.getTodoList(),
      ).thenAnswer((_) => Future.value(
          [TodoModel(id: 1, userId: 1, title: 'Todo1', completed: false)]));

      // act
      final data = await repository.getTodoList();

      // assert
      expect(data, isA<Success>());
      expect(data.toNullable(), hasLength(1));
    });

    test('return a Either object in case of error', () async {
      // arrange
      when(
        () => mockDataSource.getTodoList(),
      ).thenThrow(Exception());

      // act
      final data = await repository.getTodoList();

      // assert
      expect(data, isA<Failure>());
    });
  });
}
