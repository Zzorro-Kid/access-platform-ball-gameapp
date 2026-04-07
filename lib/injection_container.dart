import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/network_info.dart';
import 'core/shared_prefs.dart';
import 'features/game/presentation/cubit/game_cubit.dart';
import 'features/launch/data/repository/launch_repository_impl.dart';
import 'features/launch/domain/repositories/launch_repository.dart';
import 'features/launch/presentation/cubit/launch_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _initExternal();
  _initCore();
  _initLaunch();
  _initGame();
}

Future<void> _initExternal() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  sl
    ..registerLazySingleton(() => sharedPreferences)
    ..registerLazySingleton(http.Client.new);
}

void _initCore() {
  sl
    ..registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()))
    ..registerLazySingleton(() => SharedPrefs(sl()));
}

void _initLaunch() {
  sl
    ..registerLazySingleton<LaunchRepository>(
      () => LaunchRepositoryImpl(client: sl(), networkInfo: sl()),
    )
    ..registerFactory(() => LaunchCubit(repository: sl(), sharedPrefs: sl()));
}

void _initGame() {
  sl.registerFactory(() => GameCubit(sharedPrefs: sl()));
}
