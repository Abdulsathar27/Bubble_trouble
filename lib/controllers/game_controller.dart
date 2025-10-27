import 'package:flame/components.dart';
import 'package:bubbletrouble/game/components/bubble.dart';
import '../../providers/game_state_provider.dart';
import '../../game/bubble_trouble_game.dart';

class GameController {
  final GameStateProvider state;
  late BubbleTroubleGame game;

  GameController(this.state);

  void registerGame(BubbleTroubleGame gameInstance) {
    game = gameInstance;
  }

  void addScore(int points) {
    state.incrementScore(points);
  }

  void onPlayerHit() {
    state.gameOver();
    game.pauseEngine();
  }

  void splitBubble(Vector2 pos, double radius) {
    double newRadius = radius * 0.7;

    if (newRadius <= 12) {
      addScore(10);
      return;
    }

    
    game.add(
      Bubble(
        startPosition: pos.clone()..x -= newRadius,
        controllerRef: this,
        radius: newRadius,
        vx: -2.0,
        vy: -4.5,
      ),
    );

    game.add(
      Bubble(
        startPosition: pos.clone()..x += newRadius,
        controllerRef: this,
        radius: newRadius,
        vx: 2.0,
        vy: -4.5,
      ),
    );

    addScore(10);
  }

  void resetGame() {
    state.reset();
    game.resumeEngine();
    game.resetWorld();
  }
}
