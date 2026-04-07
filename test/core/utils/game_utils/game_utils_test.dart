import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamelol_app/core/theme/app_theme.dart';
import 'package:gamelol_app/core/utils/game_utils/game_utils.dart';
import 'package:gamelol_app/features/game/domain/entities/ball.dart';

void main() {
  group('GameUtils', () {
    group('createBall', () {
      test('creates ball with valid parameters', () {
        final ball = GameUtils.createBall(
          screenWidth: 400,
          ballRadius: 20,
          ballColors: AppTheme.ballColors,
        );

        expect(ball.x, greaterThanOrEqualTo(20));
        expect(ball.x, lessThanOrEqualTo(380));
        expect(ball.y, equals(-20));
        expect(ball.speed, greaterThanOrEqualTo(150));
        expect(ball.speed, lessThanOrEqualTo(300));
        expect(ball.score, greaterThanOrEqualTo(1));
        expect(ball.score, lessThanOrEqualTo(9));
        expect(ball.bounceFactor, greaterThanOrEqualTo(0.8));
        expect(ball.bounceFactor, lessThanOrEqualTo(1.2));
        expect(ball.colorIndex, greaterThanOrEqualTo(0));
        expect(ball.colorIndex, lessThan(8));
      });
    });

    group('isOutOfBounds', () {
      test('returns correct value based on ball direction', () {
        const playerY = 450.0;

        const ballMovingDown = Ball(
          x: 100,
          y: 500,
          speed: 100,
          score: 1,
          velocityX: 0,
          bounceFactor: 1,
          colorIndex: 0,
        );
        const ballMovingUp = Ball(
          x: 100,
          y: 500,
          speed: -100,
          score: 1,
          velocityX: 0,
          bounceFactor: 1,
          colorIndex: 0,
        );

        expect(GameUtils.isOutOfBounds(ballMovingDown, playerY), isTrue);
        expect(GameUtils.isOutOfBounds(ballMovingUp, playerY), isFalse);
      });
    });

    group('isOffScreen', () {
      test('returns correct value based on ball direction', () {
        const ballMovingUp = Ball(
          x: 100,
          y: -50,
          speed: -100,
          score: 1,
          velocityX: 0,
          bounceFactor: 1,
          colorIndex: 0,
        );
        const ballMovingDown = Ball(
          x: 100,
          y: -50,
          speed: 100,
          score: 1,
          velocityX: 0,
          bounceFactor: 1,
          colorIndex: 0,
        );

        expect(GameUtils.isOffScreen(ballMovingUp), isTrue);
        expect(GameUtils.isOffScreen(ballMovingDown), isFalse);
      });
    });

    group('calculateTotalScore', () {
      test('handles empty and non-empty ball lists', () {
        const emptyBalls = <Ball>[];
        expect(
          GameUtils.calculateTotalScore(currentScore: 100, balls: emptyBalls),
          equals(100),
        );

        const ballsWithScores = [
          Ball(
            x: 100,
            y: 500,
            speed: 100,
            score: 5,
            velocityX: 0,
            bounceFactor: 1,
            colorIndex: 0,
          ),
          Ball(
            x: 200,
            y: 500,
            speed: 100,
            score: 3,
            velocityX: 0,
            bounceFactor: 1,
            colorIndex: 1,
          ),
          Ball(
            x: 300,
            y: 500,
            speed: -50,
            score: 10,
            velocityX: 0,
            bounceFactor: 1,
            colorIndex: 2,
          ),
        ];

        expect(
          GameUtils.calculateTotalScore(
            currentScore: 50,
            balls: ballsWithScores,
          ),
          equals(58),
        );
      });
    });

    group('getBestScore', () {
      test('returns max of current and new score', () {
        expect(GameUtils.getBestScore(100, 150), equals(150));
        expect(GameUtils.getBestScore(150, 100), equals(150));
        expect(GameUtils.getBestScore(100, 100), equals(100));
      });
    });
  });
}
