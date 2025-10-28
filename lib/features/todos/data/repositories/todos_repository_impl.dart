import 'package:injectable/injectable.dart';
import 'package:todos_clean/core/util/fp.dart';
import 'package:todos_clean/features/todos/data/data_sources/remote_data_source.dart';
import 'package:todos_clean/features/todos/domain/entities/todo.dart';
import 'package:todos_clean/features/todos/domain/repositories/todos_repository.dart';

@Injectable(as: TodosRepository)
class TodosRepositoryImpl implements TodosRepository {
  final RemoteDataSource _dataSource;
  const TodosRepositoryImpl(this._dataSource);
  @override
  Future<Result<List<Todo>>> getTodoList() async {
    try {
      final result = await _dataSource.getTodoList();
      return Success(result);
    } catch (e) {
      return Failure('Something went wrong');
    }
  }
}
