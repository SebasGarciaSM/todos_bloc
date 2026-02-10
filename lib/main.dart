import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todos_bloc/data/repositories_impl/todos_repository_impl.dart';
import 'package:todos_bloc/domain/repositories/todos_repository.dart';
import 'package:todos_bloc/ui/bloc/todos_bloc/todos_bloc.dart';
import 'package:todos_bloc/ui/screens/home_screen.dart';

void main() {
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<TodosRepository>(
          create: (context) => TodosRepositoryImpl(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                TodosBloc(repository: context.read<TodosRepository>()),
          ),
        ],
        child: const MainApp(),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
    );
  }
}
