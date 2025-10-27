import 'package:flame/components.dart';

class CollisionHelper {
  
  static bool rectCollision(RectangleComponent a, RectangleComponent b) {
    return a.toRect().overlaps(b.toRect());
  }

 
  static bool rectCircleCollision(
      RectangleComponent rect, CircleComponent circle) {
    final rectRect = rect.toRect();
    final cx = circle.position.x + circle.radius;
    final cy = circle.position.y + circle.radius;

    final closestX = cx.clamp(rectRect.left, rectRect.right);
    final closestY = cy.clamp(rectRect.top, rectRect.bottom);

    final distanceX = cx - closestX;
    final distanceY = cy - closestY;

    final distanceSquared = distanceX * distanceX + distanceY * distanceY;
    return distanceSquared < (circle.radius * circle.radius);
  }

  static bool circleCollision(CircleComponent a, CircleComponent b) {
    final dx = (a.position.x + a.radius) - (b.position.x + b.radius);
    final dy = (a.position.y + a.radius) - (b.position.y + b.radius);
    final distanceSquared = dx * dx + dy * dy;
    final radiusSum = a.radius + b.radius;
    return distanceSquared < (radiusSum * radiusSum);
  }
}
