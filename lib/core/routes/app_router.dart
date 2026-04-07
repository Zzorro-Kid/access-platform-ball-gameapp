import 'package:flutter/material.dart';

import '../../features/game/presentation/pages/game_over_page.dart';
import '../../features/game/presentation/pages/game_page.dart';
import '../../features/launch/presentation/pages/launch_page.dart';
import '../../features/launch/presentation/pages/result_page.dart';

class AppRouter {
  static const String launchPage = '/';
  static const String resultPage = '/result';
  static const String gamePage = '/game';
  static const String gameOverPage = '/game-over';

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case launchPage:
        return MaterialPageRoute(builder: (_) => const LaunchPage());

      case resultPage:
        final result = settings.arguments as String;
        return MaterialPageRoute(builder: (_) => ResultPage(result: result));

      case gamePage:
        return MaterialPageRoute(builder: (_) => const GamePage());

      case gameOverPage:
        final result = settings.arguments as dynamic;
        return MaterialPageRoute(
          builder: (_) => GameOverPage(
            lastScore: result.lastScore,
            bestScore: result.bestScore,
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No route defined'))),
        );
    }
  }
}
