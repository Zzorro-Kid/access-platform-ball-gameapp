import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  static const _launchResultKey = 'launch_result';
  static const _isFirstLaunchKey = 'is_first_launch';
  static const _bestScoreKey = 'best_score';

  final SharedPreferences _sharedPreferences;

  SharedPrefs(this._sharedPreferences);

  Future<bool> setLaunchResult(String value) =>
      _sharedPreferences.setString(_launchResultKey, value);

  String? get launchResult => _sharedPreferences.getString(_launchResultKey);

  Future<bool> setFirstLaunchDone() =>
      _sharedPreferences.setBool(_isFirstLaunchKey, false);

  bool get isFirstLaunch =>
      _sharedPreferences.getBool(_isFirstLaunchKey) ?? true;

  Future<bool> setBestScore(int score) =>
      _sharedPreferences.setInt(_bestScoreKey, score);

  int get bestScore => _sharedPreferences.getInt(_bestScoreKey) ?? 0;
}
