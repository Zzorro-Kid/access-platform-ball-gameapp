import '../../../features/game/domain/entities/ball.dart';

class ScoreHelper {
  static int calculateTotal({
    required int currentScore,
    required List<Ball> balls,
  }) {
    final addedScore = balls
        .where((b) => b.speed > 0)
        .fold<int>(0, (sum, b) => sum + b.score);
    return currentScore + addedScore;
  }

  static int getBestScore(int current, int newScore) {
    return newScore > current ? newScore : current;
  }
}
