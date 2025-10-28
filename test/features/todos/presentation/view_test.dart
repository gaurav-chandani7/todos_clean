import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todos_clean/features/todos/domain/entities/todo.dart';
import 'package:todos_clean/features/todos/presentation/bloc/todos_bloc.dart';
import 'package:todos_clean/features/todos/presentation/view.dart';

class MockTodosBloc extends MockBloc<TodosEvent, TodosState>
    implements TodosBloc {}

void main() {
  late TodosBloc mockBloc;
  late GetIt getIt;

  setUp(() {
    mockBloc = MockTodosBloc();
    getIt = GetIt.instance;
    getIt.registerFactory<TodosBloc>(() => mockBloc);
  });

  tearDown(() {
    getIt.reset();
  });

  Widget makeTestableWidget(Widget child) {
    return MaterialApp(
      home: child,
    );
  }

  group('todos screen', () {
    testWidgets('should show cicular progress indicator when loading state', (
      tester,
    ) async {
      // arrange
      when(() => mockBloc.state).thenReturn(Loading());

      // act
      await tester.pumpWidget(makeTestableWidget(TodosScreen()));

      // assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should show listview when loaded state', (tester) async {
      // arrange
      when(
        () => mockBloc.state,
      ).thenReturn(TodosState.loaded(
          [Todo(id: 1, userId: 1, title: 'ABC', completed: false)]));

      // act
      await tester.pumpWidget(makeTestableWidget(TodosScreen()));

      // assert
      expect(find.byType(ListView), findsOneWidget);
      expect(find.text('ABC'), findsOneWidget);
    });
  });
}
