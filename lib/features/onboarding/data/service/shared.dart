import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class OnboardingSharedService {
  Future<bool> setOnboardingCompleted();

  Future<bool> isOnboardingCompleted();
}

@LazySingleton(as: OnboardingSharedService)
class OnboardingSharedServiceImpl implements OnboardingSharedService {
  final SharedPreferences _sharedPreferences;
  static const String _onboardingCompletedKey = 'onboarding_completed';

  OnboardingSharedServiceImpl(this._sharedPreferences);

  @override
  Future<bool> setOnboardingCompleted() async {
    return await _sharedPreferences.setBool(_onboardingCompletedKey, true);
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    return _sharedPreferences.getBool(_onboardingCompletedKey) ?? false;
  }
}
