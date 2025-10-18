import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: SwitchListTile(
        title: const Text('Тёмная тема'),
        value: theme.isDark,
        onChanged: (_) => theme.toggle(),
      ),
    );
  }
}
