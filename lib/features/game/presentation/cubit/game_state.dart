import 'package:equatable/equatable.dart';
import '../../domain/entities/ball.dart';

sealed class GameState extends Equatable {
  const GameState();

  @override
  List<Object?> get props => [];
}

final class GameInitial extends GameState {
  const GameInitial();
}

final class GamePlaying extends GameState {
  final int currentScore;
  final int timeLeft;
  final double playerX;
  final List<Ball> balls;

  const GamePlaying({
    required this.currentScore,
    required this.timeLeft,
    required this.playerX,
    required this.balls,
  });

  @override
  List<Object?> get props => [currentScore, timeLeft, playerX, balls];

  GamePlaying copyWith({
    int? currentScore,
    int? timeLeft,
    double? playerX,
    List<Ball>? balls,
  }) {
    return GamePlaying(
      currentScore: currentScore ?? this.currentScore,
      timeLeft: timeLeft ?? this.timeLeft,
      playerX: playerX ?? this.playerX,
      balls: balls ?? this.balls,
    );
  }
}

final class GameOver extends GameState {
  final int lastScore;
  final int bestScore;

  const GameOver({required this.lastScore, required this.bestScore});

  @override
  List<Object?> get props => [lastScore, bestScore];
}
