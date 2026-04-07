import 'package:equatable/equatable.dart';

final class Ball extends Equatable {
  final double x;
  final double y;
  final double speed;
  final int score;
  final double velocityX;
  final double bounceFactor;
  final int colorIndex;

  const Ball({
    required this.x,
    required this.y,
    required this.speed,
    required this.score,
    required this.velocityX,
    required this.bounceFactor,
    required this.colorIndex,
  });

  Ball copyWith({
    double? x,
    double? y,
    double? speed,
    int? score,
    double? velocityX,
    double? bounceFactor,
  }) {
    return Ball(
      x: x ?? this.x,
      y: y ?? this.y,
      speed: speed ?? this.speed,
      score: score ?? this.score,
      velocityX: velocityX ?? this.velocityX,
      bounceFactor: bounceFactor ?? this.bounceFactor,
      colorIndex: colorIndex,
    );
  }

  @override
  List<Object?> get props => [
    x,
    y,
    speed,
    score,
    velocityX,
    bounceFactor,
    colorIndex,
  ];
}
