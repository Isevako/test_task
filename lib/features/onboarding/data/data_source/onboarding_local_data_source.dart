import 'package:shared_preferences/shared_preferences.dart';

abstract class OnboardingLocalDataSource {
  Future<bool> isOnboardingCompleted();

  Future<void> setOnboardingCompleted({required bool value});
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  OnboardingLocalDataSourceImpl({required this._sharedPreferences});

  static const String _onboardingCompletedKey = 'onboarding_completed';

  final SharedPreferences _sharedPreferences;

  @override
  Future<bool> isOnboardingCompleted() async {
    return _sharedPreferences.getBool(_onboardingCompletedKey) ?? false;
  }

  @override
  Future<void> setOnboardingCompleted({required bool value}) async {
    await _sharedPreferences.setBool(_onboardingCompletedKey, value);
  }
}
