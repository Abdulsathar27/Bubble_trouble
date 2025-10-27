import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

class Player extends RectangleComponent with CollisionCallbacks {
  Player({
    required Vector2 position,
    required Vector2 size,
  }) : super(
          position: position,
          size: size,
          paint: Paint()..color = Colors.blue,
        ) {
    add(RectangleHitbox());
  }
}
