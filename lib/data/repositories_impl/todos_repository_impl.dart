import 'dart:convert';

import 'package:todos_bloc/data/models/todo_model.dart';
import 'package:todos_bloc/domain/entities/todo_entity.dart';
import 'package:todos_bloc/domain/repositories/todos_repository.dart';
import 'package:http/http.dart' as http;

class TodosRepositoryImpl implements TodosRepository {
  @override
  Future<List<TodoEntity>> getTodos() async {
    final url = Uri.parse("http://jsonplaceholder.typicode.com/todos");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => Todo.fromJson(item)).toList();
      } else {
        throw Exception("Error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
