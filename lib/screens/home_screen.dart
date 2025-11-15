import 'package:flutter/material.dart';
import 'layout_example.dart';
import 'button_example.dart';
import 'gesture_example.dart';
import 'inkwell_example.dart';
import 'counter_example.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Lab Manual"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildNavButton(context, "Row & Column Example", const LayoutExample()),
          _buildNavButton(context, "Button Widgets Example", const ButtonExample()),
          _buildNavButton(context, "GestureDetector Example", const GestureExample()),
          _buildNavButton(context, "InkWell Example", const InkWellExample()),
          _buildNavButton(context, "Stateful Counter Example", const CounterExample()),
        ],
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String title, Widget screen) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        },
        child: Text(title),
      ),
    );
  }
}
