import 'package:flutter/material.dart';
import 'package:second_project/shared/app_theme.dart';
import 'package:second_project/home/screens/home_screen.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {HomeScreen.routeName: (_) => HomeScreen()},
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
    );
  }
}
