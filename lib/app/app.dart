import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../presentation/home_page.dart';
import 'theme.dart';

class ThemeController extends ChangeNotifier {
  bool _isDark = false;
  bool get isDark => _isDark;
  void toggle() {
    _isDark = !_isDark;
    notifyListeners();
  }
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeController(),
      child: Consumer<ThemeController>(
        builder: (_, theme, __) => MaterialApp(
          title: 'Dmark Warehouse',
          theme: theme.isDark ? AppTheme.dark : AppTheme.light,
          home: const HomePage(),
        ),
      ),
    );
  }
}
