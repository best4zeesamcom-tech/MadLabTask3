import 'package:flutter/material.dart';

class ButtonExample extends StatelessWidget {
  const ButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Button Widgets")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Elevated Button Pressed')),
                );
              },
              child: const Text('Press Me'),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () {
                debugPrint('TextButton tapped');
              },
              child: const Text('I am a TextButton'),
            ),
          ],
        ),
      ),
    );
  }
}
