import 'package:flutter/material.dart';
import 'package:navigator_bar/ui/screens/about_screen.dart';

import '../../core/router/navigator.dart';

class AppButton extends StatelessWidget {
  const AppButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        AppNavigator.push(context, const AboutScreen());
      },
      child: const Text('Go to About Screen'),
    );
  }
}
