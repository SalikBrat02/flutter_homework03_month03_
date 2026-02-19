import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final bool isDark;
  final Function(bool) onChanged;

  const SettingsPage({
    super.key,
    required this.isDark,
    required this.onChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool isDarkTheme;

  @override
  void initState() {
    super.initState();
    isDarkTheme = widget.isDark;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Тёмная тема', style: TextStyle(fontSize: 16)),
            Switch(
              value: isDarkTheme,
              onChanged: (v) {
                setState(() => isDarkTheme = v);
                widget.onChanged(v); // 🔥 меняет тему всего приложения
              },
            ),
          ],
        ),
      ),
    );
  }
}
