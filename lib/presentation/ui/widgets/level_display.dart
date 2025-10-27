import 'package:flutter/material.dart';

class LevelDisplay extends StatelessWidget {
  const LevelDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Level: 1',
      style: TextStyle(
        color: Colors.yellow,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
