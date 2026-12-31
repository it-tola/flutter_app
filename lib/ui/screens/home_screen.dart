
import 'package:flutter/material.dart';
import 'package:navigator_bar/main.dart';

import '../components/app_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = themeController.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
            ),
            tooltip: 'Toggle theme',
            onPressed: () {
              themeController.toggleTheme();
            },
          ),
        ],
      ),
      body: const Center(
        child: AppButton(),
      ),
    );
  }
}
