import 'package:todos_clean/core/util/fp.dart';
import 'package:todos_clean/features/todos/domain/entities/todo.dart';

abstract class TodosRepository {
  Future<Result<List<Todo>>> getTodoList();
}
