import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/app_title.dart';
import '../widgets/primary_button.dart';
import '../widgets/score_row.dart';

class GameOverPage extends StatelessWidget {
  final int lastScore;
  final int bestScore;

  const GameOverPage({
    super.key,
    required this.lastScore,
    required this.bestScore,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.backgroundLight, AppTheme.backgroundDark],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLarge),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppTitle(title: AppStrings.gameOver),
              const SizedBox(height: AppDimensions.paddingLarge),
              ScoreRow(label: AppStrings.bestScore, score: bestScore),
              const SizedBox(height: 16),
              ScoreRow(label: AppStrings.lastScore, score: lastScore),
              const SizedBox(height: AppDimensions.paddingLarge),
              PrimaryButton(
                text: AppStrings.restart,
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, AppRouter.gamePage),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
