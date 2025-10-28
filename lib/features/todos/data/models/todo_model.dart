import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:todos_clean/features/todos/domain/entities/todo.dart';

part 'todo_model.freezed.dart';
part 'todo_model.g.dart';

@freezed
abstract class TodoModel extends Todo with _$TodoModel {
  const TodoModel._({
    required super.id,
    required super.userId,
    required super.completed,
    required super.title,
  });

  const factory TodoModel({
    required int id,
    required int userId,
    required bool completed,
    required String title,
  }) = _TodoModel;

  factory TodoModel.fromJson(Map<String, dynamic> json) =>
      _$TodoModelFromJson(json);
}
