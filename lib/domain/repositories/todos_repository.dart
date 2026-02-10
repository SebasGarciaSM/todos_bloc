import 'package:todos_bloc/domain/entities/todo_entity.dart';

abstract class TodosRepository {
  Future<List<TodoEntity>> getTodos();
}
