import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/game_state_provider.dart';

class ScoreDisplay extends StatelessWidget {
  const ScoreDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameStateProvider>(
      builder: (context, state, child) {
        return Text(
          'Score: ${state.score}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        );
      },
    );
  }
}
