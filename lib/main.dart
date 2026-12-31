
import 'package:flutter/material.dart';
import 'package:navigator_bar/ui/screens/home_screen.dart';
import 'core/theme/theme_controller.dart';

final ThemeController themeController = ThemeController();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Navigator App',

          themeMode: themeController.themeMode,

          // Light Theme
          theme: ThemeData(
            brightness: Brightness.light,
            colorSchemeSeed: Colors.blue,
            useMaterial3: true,
          ),

          // Dark Theme
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            colorSchemeSeed: Colors.blue,
            useMaterial3: true,
          ),

          home: const HomeScreen(),
        );
      },
    );
  }
}
