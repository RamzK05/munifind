import 'package:flutter/material.dart';

import 'screens/munifind_home.dart';
import 'theme/munifind_theme.dart';

class MuniFindApp extends StatefulWidget {
  const MuniFindApp({super.key});

  @override
  State<MuniFindApp> createState() => _MuniFindAppState();
}

class _MuniFindAppState extends State<MuniFindApp> {
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() => _isDarkMode = !_isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MuniFind',
      debugShowCheckedModeBanner: false,
      theme: MuniFindTheme.data,
      darkTheme: MuniFindTheme.darkData,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: MuniFindHome(isDarkMode: _isDarkMode, onThemeToggle: _toggleTheme),
    );
  }
}
