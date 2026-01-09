import 'package:injectable/injectable.dart';
import 'package:test_app/features/index.dart';

abstract class OnboardingInteractor {
  Future<bool> setOnboardingCompleted();
  Future<bool> isOnboardingCompleted();
}

@LazySingleton(as: OnboardingInteractor)
class OnboardingInteractorImpl implements OnboardingInteractor {
  final SetOnboardingCompletedUseCase _setOnboardingCompletedUseCase;
  final IsOnboardingCompletedUseCase _isOnboardingCompletedUseCase;

  OnboardingInteractorImpl(
    this._setOnboardingCompletedUseCase,
    this._isOnboardingCompletedUseCase,
  );

  @override
  Future<bool> setOnboardingCompleted() {
    return _setOnboardingCompletedUseCase();
  }

  @override
  Future<bool> isOnboardingCompleted() {
    return _isOnboardingCompletedUseCase();
  }
}
