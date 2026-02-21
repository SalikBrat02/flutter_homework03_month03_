import '../add/todo.dart';
import 'app_database.dart';

class TodoRepository {
  final AppDatabase db;

  TodoRepository(this.db);

  List<Todo> getTodos() => db.getTodos();

  void addTodo(Todo todo) {
    db.addTodo(todo);
  }
}