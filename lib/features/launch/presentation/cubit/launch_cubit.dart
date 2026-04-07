import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/shared_prefs.dart';
import '../../domain/repositories/launch_repository.dart';
import 'launch_state.dart';

class LaunchCubit extends Cubit<LaunchState> {
  final LaunchRepository repository;
  final SharedPrefs sharedPrefs;

  LaunchCubit({required this.repository, required this.sharedPrefs})
    : super(const LaunchInitial());

  Future<void> checkLaunch() async {
    emit(const LaunchLoading());

    final isFirstLaunch = sharedPrefs.isFirstLaunch;

    if (!isFirstLaunch) {
      final savedResult = sharedPrefs.launchResult;
      if (savedResult != null) {
        emit(LaunchSuccess(result: savedResult));
      } else {
        emit(const LaunchFailure());
      }
      return;
    }

    final result = await repository.fetchLaunchResult();

    result.fold((failure) => emit(const LaunchFailure()), (data) async {
      await sharedPrefs.setLaunchResult(data.result);
      await sharedPrefs.setFirstLaunchDone();
      emit(LaunchSuccess(result: data.result));
    });
  }
}
