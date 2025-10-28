import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todos_clean/core/errors/failure.dart';
import 'package:todos_clean/core/network/http_client.dart';
import 'package:todos_clean/features/todos/data/data_sources/remote_data_source.dart';
import 'package:todos_clean/features/todos/data/models/todo_model.dart';

class MockHttpClient extends Mock implements HttpClient {}

void main() {
  late RemoteDataSource remoteDataSource;
  late MockHttpClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockHttpClient();
    remoteDataSource = RemoteDataSource(mockHttpClient);
  });

  group('data source', () {
    test('should return todo list on successful response', () async {
      final todos = [
        {
          "userId": 1,
          "id": 1,
          "title": "delectus aut autem",
          "completed": false,
        },
        {
          "userId": 1,
          "id": 2,
          "title": "quis ut nam facilis et officia qui",
          "completed": false,
        },
      ];
      when(
        () => mockHttpClient.get(path: '/todos'),
      ).thenAnswer((_) async => todos);

      final result = await remoteDataSource.getTodoList();
      expect(result, isA<List<TodoModel>>());
      expect(result, hasLength(2));
    });
    test('should throw parsing failure on invalid data', () async {
      final todos = [
        {"userId": 1, "id": 1, "title": "delectus aut autem"},
        {
          "userId": 1,
          "id": 2,
          "title": "quis ut nam facilis et officia qui",
          "completed": false,
        },
      ];
      when(
        () => mockHttpClient.get(path: '/todos'),
      ).thenAnswer((_) async => todos);

      expect(
        () => remoteDataSource.getTodoList(),
        throwsA(isA<ParsingFailure>()),
      );
    });
    test('should throw network failure on failed network call', () {
      when(
        () => mockHttpClient.get(path: '/todos'),
      ).thenThrow(NetworkFailure());

      expect(
        () => remoteDataSource.getTodoList(),
        throwsA(isA<NetworkFailure>()),
      );
    });

    test('should throw failure if response is not a list', () {
      final todos = {"userId": 1, "id": 1, "title": "delectus aut autem"};
      when(
        () => mockHttpClient.get(path: '/todos'),
      ).thenAnswer((_) async => todos);
      expect(()=> remoteDataSource.getTodoList(), throwsA(isA<ParsingFailure>()));
    });
  });
}
