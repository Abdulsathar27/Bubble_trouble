import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import '../../core/constants/dimensions.dart';

class Projectile extends RectangleComponent with CollisionCallbacks {
  double speed;

  Projectile({
    required Vector2 startPosition,
    this.speed = 4.0,
  }) : super(
          position: startPosition,
          size: Vector2(
            GameDimensions.projectileWidth,
            GameDimensions.projectileHeight,
          ),
          paint: Paint()..color = Colors.red,
        ) {
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Move up
    position.y -= speed;

    // Remove when leaving the top boundary
    if (position.y < -size.y) {
      removeFromParent();
    }
  }
}
