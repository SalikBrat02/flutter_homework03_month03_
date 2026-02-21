import 'package:flutter/material.dart';
import 'package:flutter_figma_1/home/homePage.dart';
import 'data/app_database.dart';
import 'data/todo_repository.dart';

void main() {
  final db = AppDatabase();
  final repo = TodoRepository(db);

  runApp(MyApp(repo: repo));
}

class MyApp extends StatefulWidget {
  final TodoRepository repo;

  const MyApp({super.key, required this.repo});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkTheme = false;

  void changeTheme(bool value) {
    setState(() => isDarkTheme = value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      home: MyHomePage(
        isDark: isDarkTheme,
        onThemeChanged: changeTheme,
        repo: widget.repo,
      ),
    );
  }
}

