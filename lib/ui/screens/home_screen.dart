import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todos_bloc/ui/bloc/todos_bloc/todos_bloc.dart';
import 'package:todos_bloc/ui/bloc/todos_bloc/todos_event.dart';
import 'package:todos_bloc/ui/bloc/todos_bloc/todos_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todos"),
      ),
      body: BlocBuilder<TodosBloc, TodosState>(
        builder: (context, state) {
          switch (state) {
            case TodosInitial():
              return Center(
                child: ElevatedButton(
                  onPressed: () =>
                      context.read<TodosBloc>().add(LoadTodosEvent()),
                  child: const Text("Press to load data"),
                ),
              );
            case TodosLoading():
              return Center(child: CircularProgressIndicator());
            case TodosSuccess():
              return ListView.builder(
                itemCount: state.data.length,
                itemBuilder: (context, index) {
                  final todo = state.data[index];
                  return ListTile(
                    title: Text(todo.title),
                  );
                },
              );
            case TodosError():
              return Center(
                child: Text(state.message),
              );
          }
        },
      ),
    );
  }
}
