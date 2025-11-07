import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/animated_list_screen.dart';

void main() {
  runApp(const AdvancedUiLabApp());
}

class AdvancedUiLabApp extends StatefulWidget {
  const AdvancedUiLabApp({super.key});

  @override
  State<AdvancedUiLabApp> createState() => _AdvancedUiLabAppState();
}

class _AdvancedUiLabAppState extends State<AdvancedUiLabApp> {
  bool _isDark = false;

  void _toggleTheme(bool value) {
    setState(() => _isDark = value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Advanced UI Lab',
      theme: ThemeData.light().copyWith(
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.indigo),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark().copyWith(useMaterial3: true),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (ctx) => HomeScreen(onThemeChanged: _toggleTheme, isDark: _isDark),
        '/animatedList': (ctx) => const AnimatedListScreen(),
      },
    );
  }
}
