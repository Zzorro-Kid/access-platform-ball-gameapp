import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/shared_prefs.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/game_utils/game_utils.dart';
import '../../domain/entities/ball.dart';
import 'game_state.dart';

class GameCubit extends Cubit<GameState> {
  final SharedPrefs _sharedPrefs;

  Timer? _gameTimer;
  Timer? _spawnTimer;
  double _playerWidth = 100.0;

  GameCubit({required SharedPrefs sharedPrefs})
    : _sharedPrefs = sharedPrefs,
      super(GameInitial());

  void startGame({required double screenWidth}) {
    _playerWidth = (screenWidth * AppTheme.playerWidthRatio).clamp(
      AppTheme.minPlayerWidth,
      AppTheme.maxPlayerWidth,
    );

    emit(
      GamePlaying(
        currentScore: 0,
        timeLeft: AppTheme.gameDuration,
        playerX: screenWidth / 2,
        balls: [],
      ),
    );

    _startTimers(screenWidth);
  }

  void _startTimers(double screenWidth) {
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      switch (state) {
        case GamePlaying(:final timeLeft) when timeLeft <= 1:
          _endGame(state as GamePlaying);
        case GamePlaying(:final timeLeft):
          emit((state as GamePlaying).copyWith(timeLeft: timeLeft - 1));
        case _:
          break;
      }
    });

    _spawnTimer = Timer.periodic(
      Duration(milliseconds: (AppTheme.ballSpawnInterval * 1000).toInt()),
      (_) => _spawnBall(screenWidth),
    );
  }

  void movePlayer(double deltaX, double screenWidth) {
    switch (state) {
      case GamePlaying(:final playerX):
        final newX = (playerX + deltaX).clamp(
          _playerWidth / 2,
          screenWidth - _playerWidth / 2,
        );
        emit((state as GamePlaying).copyWith(playerX: newX));
      case _:
        break;
    }
  }

  void _spawnBall(double screenWidth) {
    switch (state) {
      case GamePlaying(:final balls) when balls.length < AppTheme.maxBalls:
        final newBall = GameUtils.createBall(
          screenWidth: screenWidth,
          ballRadius: AppTheme.ballRadius,
          ballColors: AppTheme.ballColors,
        );
        emit((state as GamePlaying).copyWith(balls: [...balls, newBall]));
      case _:
        break;
    }
  }

  void updateGame(double dt, double screenWidth, double screenHeight) {
    switch (state) {
      case GamePlaying(:final currentScore, :final balls, :final playerX):
        final updated = _processBalls(
          balls: balls,
          dt: dt,
          screenWidth: screenWidth,
          playerX: playerX,
          playerY: screenHeight - AppTheme.playerBottomOffset,
        );
        emit(
          (state as GamePlaying).copyWith(
            currentScore: currentScore + updated.addedScore,
            balls: updated.balls,
          ),
        );
      case _:
        break;
    }
  }

  ({List<Ball> balls, int addedScore}) _processBalls({
    required List<Ball> balls,
    required double dt,
    required double screenWidth,
    required double playerX,
    required double playerY,
  }) {
    final playerLeft = playerX - _playerWidth / 2;
    final playerRight = playerX + _playerWidth / 2;

    List<Ball> updatedBalls = [];
    int addedScore = 0;

    for (final ball in balls) {
      final processed = _processBall(
        ball: ball,
        dt: dt,
        screenWidth: screenWidth,
        playerY: playerY,
        playerLeft: playerLeft,
        playerRight: playerRight,
      );

      if (GameUtils.isOutOfBounds(processed, playerY)) {
        addedScore += processed.score;
        continue;
      }

      if (GameUtils.isOffScreen(processed)) {
        continue;
      }

      updatedBalls.add(processed);
    }

    return (balls: updatedBalls, addedScore: addedScore);
  }

  Ball _processBall({
    required Ball ball,
    required double dt,
    required double screenWidth,
    required double playerY,
    required double playerLeft,
    required double playerRight,
  }) {
    double newY = ball.y + ball.speed * dt;
    double newX = ball.x + ball.velocityX * dt;

    newX = newX.clamp(AppTheme.ballRadius, screenWidth - AppTheme.ballRadius);

    final hit = _checkCollision(
      ballY: newY,
      ballX: newX,
      playerY: playerY,
      playerLeft: playerLeft,
      playerRight: playerRight,
      ballSpeed: ball.speed,
    );

    if (hit) {
      return ball.copyWith(
        x: newX,
        y: playerY - 10 - AppTheme.ballRadius,
        speed: -ball.speed.abs() * ball.bounceFactor,
        score: ball.score + 1,
      );
    }

    return ball.copyWith(x: newX, y: newY);
  }

  bool _checkCollision({
    required double ballY,
    required double ballX,
    required double playerY,
    required double playerLeft,
    required double playerRight,
    required double ballSpeed,
  }) {
    return ballY + AppTheme.ballRadius >= playerY - 10 &&
        ballY - AppTheme.ballRadius <= playerY + 10 &&
        ballX >= playerLeft - AppTheme.ballRadius &&
        ballX <= playerRight + AppTheme.ballRadius &&
        ballSpeed > 0;
  }

  void _endGame(GamePlaying playing) {
    _stopTimers();

    final totalScore =
        playing.currentScore +
        playing.balls
            .where((b) => b.speed > 0)
            .fold<int>(0, (sum, b) => sum + b.score);
    final currentBest = _getBestScore();
    final newBest = totalScore > currentBest ? totalScore : currentBest;

    _saveBestScore(newBest);
    emit(GameOver(lastScore: totalScore, bestScore: newBest));
  }

  int _getBestScore() => _sharedPrefs.bestScore;

  void _saveBestScore(int score) => _sharedPrefs.setBestScore(score);

  void _stopTimers() {
    _gameTimer?.cancel();
    _spawnTimer?.cancel();
  }

  double get playerWidth => _playerWidth;

  @override
  Future<void> close() {
    _stopTimers();
    return super.close();
  }
}
