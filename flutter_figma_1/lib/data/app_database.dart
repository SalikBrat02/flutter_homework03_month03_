import '../add/todo.dart';

class AppDatabase {
  final List<Todo> _todos = [];

  List<Todo> getTodos() => _todos;

  void addTodo(Todo todo) {
    _todos.add(todo);
  }
}