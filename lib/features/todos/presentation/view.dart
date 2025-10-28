import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:todos_clean/features/todos/presentation/bloc/todos_bloc.dart';

class TodosScreen extends StatelessWidget {
  const TodosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todos'),
      ),
      body: BlocProvider(
        create: (_) => GetIt.instance<TodosBloc>(),
        child: BlocBuilder<TodosBloc, TodosState>(
            builder: (context, state) => switch (state) {
                  Loading() => const Center(child: CircularProgressIndicator()),
                  Loaded(:final data) => ListView.builder(
                      // Empty list case should be handled
                      // Can use pagination
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final todo = data[index];
                        return ListTile(
                          title: Text(todo.title),
                          // Can use localization
                          subtitle: Text('Completed: ${todo.completed}'),
                        );
                      },
                    ),
                  // Can use error message with retry button
                  Error(:final message) =>
                    Center(child: Text('Error: $message')),
                }),
      ),
    );
  }
}
