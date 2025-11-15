import 'package:flutter/material.dart';

class CounterExample extends StatefulWidget {
  const CounterExample({super.key});

  @override
  State<CounterExample> createState() => _CounterExampleState();
}

class _CounterExampleState extends State<CounterExample> {
  int _counter = 0;

  void _increment() {
    setState(() => _counter++);
  }

  void _reset() {
    setState(() => _counter = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stateful Counter Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Count: $_counter", style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _increment, child: const Text("Add +1")),
            TextButton(onPressed: _reset, child: const Text("Reset")),
          ],
        ),
      ),
    );
  }
}
