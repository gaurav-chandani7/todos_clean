import 'package:injectable/injectable.dart';
import 'package:todos_clean/core/errors/failure.dart';
import 'package:todos_clean/core/network/http_client.dart';
import 'package:todos_clean/features/todos/data/models/todo_model.dart';

@Injectable()
class RemoteDataSource {
  final HttpClient _client;
  RemoteDataSource(this._client);
  Future<List<TodoModel>> getTodoList() async {
    try {
      final data = await _client.get(path: '/todos');
      if (data is! List) throw ParsingFailure();
      final todos = data.map((e) => TodoModel.fromJson(e)).toList();
      return todos;
    } on Failure {
      rethrow;
    } catch (e) {
      throw ParsingFailure();
    }
  }
}
