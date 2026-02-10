import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todos_bloc/domain/repositories/todos_repository.dart';
import 'package:todos_bloc/ui/bloc/todos_bloc/todos_event.dart';
import 'package:todos_bloc/ui/bloc/todos_bloc/todos_state.dart';

class TodosBloc extends Bloc<TodosEvent, TodosState> {
  final TodosRepository repository;

  TodosBloc({required this.repository}) : super(TodosInitial()) {
    // Manage event
    on<LoadTodosEvent>(
      (event, emit) async {
        emit(TodosLoading());
        try {
          final data = await repository.getTodos();
          emit(TodosSuccess(data));
        } catch (e) {
          emit(TodosError(e.toString()));
        }
      },
    );
  }
}
