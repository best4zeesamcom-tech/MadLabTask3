import 'package:flutter/material.dart';

class GestureExample extends StatefulWidget {
  const GestureExample({super.key});

  @override
  State<GestureExample> createState() => _GestureExampleState();
}

class _GestureExampleState extends State<GestureExample> {
  Color _boxColor = Colors.blue;

  void _changeColor() {
    setState(() {
      _boxColor = _boxColor == Colors.blue ? Colors.orange : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gesture Detector")),
      body: Center(
        child: GestureDetector(
          onTap: _changeColor,
          child: AnimatedContainer(
            width: 150,
            height: 150,
            duration: const Duration(milliseconds: 300),
            color: _boxColor,
            alignment: Alignment.center,
            child: const Text(
              'Tap Me',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
