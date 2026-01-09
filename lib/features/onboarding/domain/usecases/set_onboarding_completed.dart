import 'package:injectable/injectable.dart';
import 'package:test_app/features/index.dart';

@injectable
class SetOnboardingCompletedUseCase {
  final OnboardingSharedService _onboardingSharedService;

  SetOnboardingCompletedUseCase(this._onboardingSharedService);

  Future<bool> call() => _onboardingSharedService.setOnboardingCompleted();
}
