import '../add/todo.dart';
import '../data/todo_repository.dart';

class AddViewModel {
  final TodoRepository repo;

  AddViewModel(this.repo);

  void addTask(String title) {
    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      date: DateTime.now(),
    );

    repo.addTodo(todo);
  }
}