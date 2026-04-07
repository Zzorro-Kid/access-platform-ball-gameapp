import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routes/app_router.dart';
import '../../../../core/utils/ui_utils/ui_utils.dart';
import '../../../../injection_container.dart';
import '../cubit/launch_cubit.dart';
import '../cubit/launch_state.dart';

class LaunchPage extends StatelessWidget {
  const LaunchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          LaunchCubit(repository: sl(), sharedPrefs: sl())..checkLaunch(),
      child: BlocListener<LaunchCubit, LaunchState>(
        listener: (context, state) {
          switch (state) {
            case LaunchSuccess():
              Navigator.pushReplacementNamed(
                context,
                AppRouter.resultPage,
                arguments: state.result,
              );
            case LaunchFailure():
              Navigator.pushReplacementNamed(context, AppRouter.gamePage);
            default:
              break;
          }
        },
        child: Scaffold(body: UiUtils.buildLoadingIndicator()),
      ),
    );
  }
}
