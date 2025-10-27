import 'package:bubbletrouble/controllers/game_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flame/game.dart';
import '../../../providers/game_state_provider.dart';
import '../../../game/bubble_trouble_game.dart';
import '../widgets/control_buttons.dart';
import '../widgets/score_display.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameStateProvider provider;
  late GameController controller;
  late BubbleTroubleGame game;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<GameStateProvider>(context, listen: false);
    controller = GameController(provider);
    game = BubbleTroubleGame(controller);
    controller.registerGame(game);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          GameWidget(game: game),

          const Positioned(top: 20, left: 20, child: ScoreDisplay()),

          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: ControlButtons(game: game),
          ),

          Consumer<GameStateProvider>(
            builder: (context, state, child) {
              if (state.isGameOver) {
                return Container(
                  alignment: Alignment.center,
                  color: Colors.black54,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'GAME OVER',
                        style: TextStyle(color: Colors.red, fontSize: 35),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          controller.resetGame();
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
