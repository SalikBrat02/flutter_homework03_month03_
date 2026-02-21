import 'package:flutter/material.dart';
import 'package:flutter_figma_1/add/add_toDo_Page.dart';
import 'package:flutter_figma_1/add/settings_page.dart';
import 'package:flutter_figma_1/add/todo.dart';
import 'package:flutter_figma_1/data/todo_repository.dart';

class MyHomePage extends StatefulWidget {
  final bool isDark;
  final TodoRepository repo;
  final Function(bool) onThemeChanged;

  const MyHomePage({
    required this.repo,
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Todo> get todos => widget.repo.getTodos();

  void toggle(int i) {
    setState(() => todos[i].isDone = !todos[i].isDone);
  }

  void addTodo(String title) {
    widget.repo.addTodo(
      Todo(
        id: DateTime.now().millisecondsSinceEpoch,
        title: title,
        date: DateTime.now(),
      ),
    );
    setState(() {});
  }

  String formatTime(DateTime d) {
    final h = d.hour.toString().padLeft(2, '0');
    final m = d.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: scheme.surface,
        elevation: 0,
        title: Text('Мои задачи'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsPage(
                    isDark: widget.isDark,
                    onChanged: widget.onThemeChanged,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, i) {
                  final t = todos[i];

                  return GestureDetector(
                    onTap: () => toggle(i),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white, width: 2),
                              borderRadius: BorderRadius.circular(4),
                              color: t.isDone
                                  ? Colors.white
                                  : Colors.transparent,
                            ),
                            child: t.isDone
                                ? const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: Colors.blue,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              t.title,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                decoration: t.isDone
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                          ),
                          Text(
                            formatTime(t.date),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () async {
                  final saved = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddPage(repo: widget.repo),
                    ),
                  );
                  if (saved == true) {
                    setState(() {});
                  }
                },
                child: const Text('+  Добавить задачу'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
