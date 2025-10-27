import 'package:flutter/material.dart';
import '../../../../game/bubble_trouble_game.dart';

class ControlButtons extends StatelessWidget {
  final BubbleTroubleGame game;

  const ControlButtons({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
          onPressed: () => game.moveLeft(),
          child: const Icon(Icons.arrow_left, color: Colors.white),
        ),
        const SizedBox(width: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
          onPressed: () => game.moveRight(),
          child: const Icon(Icons.arrow_right, color: Colors.white),
        ),
        const SizedBox(width: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () => game.shoot(),
          child: const Icon(Icons.arrow_upward, color: Colors.white),
        ),
      ],
    );
  }
}
