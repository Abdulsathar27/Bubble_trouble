import 'package:bubbletrouble/controllers/game_controller.dart';
import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import '../../core/constants/dimensions.dart';
import 'projectile.dart';

class Bubble extends CircleComponent with CollisionCallbacks {
  double vx;                 // horizontal velocity
  double vy;                 // vertical velocity
  final double gravity = 0.15;
  final double radius;
  final GameController controller;

  Bubble({
    required Vector2 startPosition,
    this.radius = GameDimensions.bubbleDefaultRadius,
    required GameController controllerRef,
    double vx = 1.5,         // <-- now accepted as named params
    double vy = -5.0,        // <-- now accepted as named params
  })  : controller = controllerRef,
        vx = vx,
        vy = vy,
        super(
          position: startPosition,
          radius: radius,
          paint: Paint()..color = Colors.green,
        ) {
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Integrate velocity
    position.x += vx;
    position.y += vy;
    vy += gravity;

    // Wall bounce
    if (position.x <= 0 || position.x >= GameDimensions.gameWidth - radius * 2) {
      vx = -vx;
      // keep inside bounds
      position.x = position.x.clamp(0, GameDimensions.gameWidth - radius * 2);
    }

    // Ground bounce
    if (position.y >= GameDimensions.gameHeight - radius * 2) {
      position.y = GameDimensions.gameHeight - radius * 2;
      vy = -vy * 0.92;
    }
  }

  @override
  void onCollision(Set<Vector2> points, PositionComponent other) {
    super.onCollision(points, other);

    if (other is Projectile) {
      other.removeFromParent();
      removeFromParent();
      controller.addScore(10);
      controller.splitBubble(position.clone(), radius);
    }

  }
}
