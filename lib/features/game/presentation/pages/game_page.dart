import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/ui_utils/ui_utils.dart';
import '../../../../injection_container.dart';
import '../cubit/game_cubit.dart';
import '../cubit/game_state.dart';
import 'game_painter.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _gameLoopController;
  late GameCubit _gameCubit;

  @override
  void initState() {
    super.initState();
    _gameCubit = sl<GameCubit>();
    _gameLoopController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
    _gameLoopController.addListener(_onGameTick);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final size = MediaQuery.of(context).size;
      _gameCubit.startGame(screenWidth: size.width);
    });
  }

  void _onGameTick() {
    final size = MediaQuery.of(context).size;
    _gameCubit.updateGame(1 / 60, size.width, size.height);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _gameCubit,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundDark,
        body: BlocBuilder<GameCubit, GameState>(
          builder: (context, state) {
            switch (state) {
              case GamePlaying():
                return _buildGame(context, state);
              case GameOver():
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  Navigator.pushReplacementNamed(
                    context,
                    '/game-over',
                    arguments: state,
                  );
                });
                return UiUtils.buildLoadingIndicator();
              case _:
                return UiUtils.buildLoadingIndicator();
            }
          },
        ),
      ),
    );
  }

  Widget _buildGame(BuildContext context, GamePlaying state) {
    final size = MediaQuery.of(context).size;
    final playerWidth = context.read<GameCubit>().playerWidth;

    return GestureDetector(
      onHorizontalDragUpdate: (details) =>
          _onHandleDragUpdate(details, size.width),
      child: Stack(
        children: [
          _buildGameCanvas(state, playerWidth, size),
          _buildTimer(state),
        ],
      ),
    );
  }

  void _onHandleDragUpdate(DragUpdateDetails details, double screenWidth) {
    _gameCubit.movePlayer(details.delta.dx, screenWidth);
  }

  Widget _buildGameCanvas(GamePlaying state, double playerWidth, Size size) {
    return CustomPaint(
      size: size,
      painter: GamePainter(state: state, playerWidth: playerWidth),
    );
  }

  Widget _buildTimer(GamePlaying state) {
    return Positioned(
      top: AppTheme.timerTopOffset,
      left: 0,
      right: 0,
      child: Center(
        child: Text(
          '${state.timeLeft}',
          style: TextStyle(
            color: AppTheme.timerColor,
            fontSize: AppTheme.timerFontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _gameLoopController.removeListener(_onGameTick);
    _gameLoopController.dispose();
    super.dispose();
  }
}
