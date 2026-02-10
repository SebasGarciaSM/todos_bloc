import 'package:todos_bloc/domain/entities/todo_entity.dart';

class Todo extends TodoEntity {
  Todo({
    required super.userId,
    required super.id,
    required super.title,
    required super.completed,
  });

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
    userId: json["userId"],
    id: json["id"],
    title: json["title"],
    completed: json["completed"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "completed": completed,
  };
}
