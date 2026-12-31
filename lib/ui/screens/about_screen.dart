import 'package:flutter/material.dart';
import 'package:navigator_bar/ui/screens/profile_screen.dart';

import '../../core/router/navigator.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to About Screen',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                AppNavigator.push(context, ProfileScreen());
              },
              child: const Text('Next: Profile'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                AppNavigator.pop(context);
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
