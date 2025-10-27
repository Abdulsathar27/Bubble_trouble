class ProjectileModel {
  double x;
  double y;
  double speed; // Vertical movement speed

  ProjectileModel({
    required this.x,
    required this.y,
    this.speed = 4.0,
  });
}
