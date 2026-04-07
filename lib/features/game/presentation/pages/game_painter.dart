import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../cubit/game_state.dart';

class GamePainter extends CustomPainter {
  final GamePlaying state;
  final double playerWidth;

  GamePainter({required this.state, required this.playerWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final playerY = size.height - AppTheme.playerBottomOffset;

    for (final ball in state.balls) {
      final color =
          AppTheme.ballColors[ball.colorIndex % AppTheme.ballColors.length];
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;

      canvas.drawCircle(Offset(ball.x, ball.y), AppTheme.ballRadius, paint);

      final textPainter = TextPainter(
        text: TextSpan(
          text: '${ball.score}',
          style: TextStyle(
            color: AppTheme.timerColor,
            fontSize: AppTheme.scoreFontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(ball.x - textPainter.width / 2, ball.y - textPainter.height / 2),
      );
    }

    final playerPaint = Paint()
      ..color = AppTheme.playerColor
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(state.playerX, playerY),
          width: playerWidth,
          height: AppTheme.playerHeight,
        ),
        const Radius.circular(AppTheme.playerCornerRadius),
      ),
      playerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant GamePainter oldDelegate) {
    return oldDelegate.state != state || oldDelegate.playerWidth != playerWidth;
  }
}
