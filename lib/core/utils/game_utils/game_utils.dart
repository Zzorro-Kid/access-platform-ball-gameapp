import 'package:flutter/material.dart';
import 'package:gamelol_app/features/game/domain/entities/ball.dart';

import 'ball_factory.dart';
import 'score_helper.dart';

class GameUtils {
  static Ball createBall({
    required double screenWidth,
    required double ballRadius,
    required List<Color> ballColors,
  }) {
    return BallFactory.create(
      screenWidth: screenWidth,
      ballRadius: ballRadius,
      ballColors: ballColors,
    );
  }

  static bool isOutOfBounds(Ball ball, double playerY) {
    return ball.speed > 0 && ball.y > playerY + 30;
  }

  static bool isOffScreen(Ball ball) {
    return ball.speed < 0 && ball.y < -30;
  }

  static int calculateTotalScore({
    required int currentScore,
    required List<Ball> balls,
  }) {
    return ScoreHelper.calculateTotal(currentScore: currentScore, balls: balls);
  }

  static int getBestScore(int current, int newScore) {
    return ScoreHelper.getBestScore(current, newScore);
  }
}
