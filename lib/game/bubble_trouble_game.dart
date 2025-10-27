import 'package:bubbletrouble/controllers/game_controller.dart';
import 'package:flame/game.dart';
import '../core/constants/dimensions.dart';
import 'components/player.dart';
import 'components/bubble.dart';
import 'components/projectile.dart';

class BubbleTroubleGame extends FlameGame with HasCollisionDetection {
  late Player player;
  final GameController controller;

  BubbleTroubleGame(this.controller);

  @override
  Future<void> onLoad() async {
    camera.viewfinder.visibleGameSize = Vector2(
      GameDimensions.gameWidth,
      GameDimensions.gameHeight,
    );
    camera.viewfinder.position = Vector2(
      GameDimensions.gameWidth / 2,
      GameDimensions.gameHeight / 2,
    );

    controller.registerGame(this);

    _spawnPlayer();
    _spawnInitialBubbles();
  }

  void _spawnPlayer() {
    player = Player(
      position: Vector2(
        (GameDimensions.gameWidth - GameDimensions.playerWidth) / 2,
        GameDimensions.gameHeight - 50,
      ),
      size: Vector2(
        GameDimensions.playerWidth,
        GameDimensions.playerHeight,
      ),
    );
    add(player);
  }

  void _spawnInitialBubbles() {
    final List<Vector2> startPositions = [
      Vector2(50, 200),
      Vector2(120, 180),
      Vector2(200, 160),
      Vector2(280, 200),
      Vector2(340, 250),
      Vector2(180, 220),
    ];

    for (int i = 0; i < startPositions.length; i++) {
      add(
        Bubble(
          startPosition: startPositions[i],
          controllerRef: controller,
          radius: GameDimensions.bubbleDefaultRadius,
          vx: i.isEven ? 2.0 : -2.0,
          vy: -4.5,
        ),
      );
    }
  }

  void moveLeft() {
    if (player.position.x > 0) {
      player.position.x -= 10;
    }
  }

  void moveRight() {
    if (player.position.x < GameDimensions.gameWidth - GameDimensions.playerWidth) {
      player.position.x += 10;
    }
  }

  void shoot() {
    final projectile = Projectile(
      startPosition: Vector2(
        player.position.x + GameDimensions.playerWidth / 2 - GameDimensions.projectileWidth / 2,
        player.position.y - GameDimensions.projectileHeight,
      ),
    );
    add(projectile);
  }

  void resetWorld() {
    children.whereType<Bubble>().forEach((bubble) => bubble.removeFromParent());
    children.whereType<Projectile>().forEach((proj) => proj.removeFromParent());
    player.removeFromParent();

    _spawnPlayer();
    _spawnInitialBubbles();
  }
}
