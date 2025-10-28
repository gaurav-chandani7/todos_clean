import 'package:injectable/injectable.dart';
import 'package:todos_clean/core/util/fp.dart';
import 'package:todos_clean/features/todos/domain/entities/todo.dart';
import 'package:todos_clean/features/todos/domain/repositories/todos_repository.dart';

@Injectable()
class FetchTodosUsecase {
  final TodosRepository _repository;
  FetchTodosUsecase(this._repository);
  Future<Result<List<Todo>>> call() => _repository.getTodoList();
}
