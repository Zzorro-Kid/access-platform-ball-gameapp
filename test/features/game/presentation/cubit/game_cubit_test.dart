import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:gamelol_app/core/shared_prefs.dart';
import 'package:gamelol_app/core/theme/app_theme.dart';
import 'package:gamelol_app/features/game/domain/entities/ball.dart';
import 'package:gamelol_app/features/game/presentation/cubit/game_cubit.dart';
import 'package:gamelol_app/features/game/presentation/cubit/game_state.dart';

class MockSharedPrefs extends Mock implements SharedPrefs {}

void main() {
  late MockSharedPrefs mockSharedPrefs;
  late GameCubit cubit;

  setUp(() {
    mockSharedPrefs = MockSharedPrefs();
    when(() => mockSharedPrefs.bestScore).thenReturn(0);
    when(
      () => mockSharedPrefs.setBestScore(any()),
    ).thenAnswer((_) async => true);
    cubit = GameCubit(sharedPrefs: mockSharedPrefs);
  });

  group('GameCubit', () {
    test('initial state is GameInitial', () {
      expect(cubit.state, equals(const GameInitial()));
    });

    blocTest<GameCubit, GameState>(
      'startGame and movePlayer work correctly',
      build: () => cubit,
      act: (cubit) async {
        cubit.startGame(screenWidth: 400);
        await Future.delayed(const Duration(milliseconds: 10));
        cubit.movePlayer(50, 400);
      },
      expect: () => [
        isA<GamePlaying>()
            .having((s) => s.currentScore, 'currentScore', 0)
            .having((s) => s.timeLeft, 'timeLeft', AppTheme.gameDuration)
            .having((s) => s.playerX, 'playerX', 200),
        isA<GamePlaying>().having((s) => s.playerX, 'playerX', 250),
      ],
    );

    blocTest<GameCubit, GameState>(
      'startGame clamps playerWidth for large screens',
      build: () => cubit,
      act: (cubit) => cubit.startGame(screenWidth: 1000),
      expect: () => [
        isA<GamePlaying>().having((s) => s.playerX, 'playerX', 500),
      ],
    );

    blocTest<GameCubit, GameState>(
      'movePlayer does not emit when at boundaries',
      build: () => cubit,
      seed: () => const GamePlaying(
        currentScore: 0,
        timeLeft: 60,
        playerX: 350,
        balls: [],
      ),
      act: (cubit) => cubit.movePlayer(100, 400),
      expect: () => [],
    );

    blocTest<GameCubit, GameState>(
      'updateGame updates ball positions',
      build: () => cubit,
      seed: () => GamePlaying(
        currentScore: 0,
        timeLeft: 60,
        playerX: 200,
        balls: [
          const Ball(
            x: 100,
            y: 0,
            speed: 100,
            score: 1,
            velocityX: 0,
            bounceFactor: 1,
            colorIndex: 0,
          ),
        ],
      ),
      act: (cubit) => cubit.updateGame(0.016, 400, 800),
      expect: () => [
        isA<GamePlaying>().having(
          (s) => s.balls.first.y,
          'ball y',
          greaterThan(0),
        ),
      ],
    );
  });
}
