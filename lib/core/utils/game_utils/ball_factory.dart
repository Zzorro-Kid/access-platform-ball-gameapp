import 'dart:math';
import 'package:flutter/material.dart' show Color;
import '../../../features/game/domain/entities/ball.dart';

class BallFactory {
  static final _random = Random();

  static Ball create({
    required double screenWidth,
    required double ballRadius,
    required List<Color> ballColors,
  }) {
    final bounceFactor = 0.8 + _random.nextDouble() * 0.4;
    final speed = 150 + _random.nextDouble() * 150;
    final velocityX = (_random.nextDouble() - 0.5) * 50;

    return Ball(
      x: _random.nextDouble() * (screenWidth - 40) + 20,
      y: -ballRadius,
      speed: speed,
      score: 1 + _random.nextInt(9),
      velocityX: velocityX,
      bounceFactor: bounceFactor,
      colorIndex: _random.nextInt(ballColors.length),
    );
  }
}
