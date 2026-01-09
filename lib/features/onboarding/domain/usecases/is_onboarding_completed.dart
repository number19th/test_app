import 'package:injectable/injectable.dart';
import 'package:test_app/features/index.dart';

@injectable
class IsOnboardingCompletedUseCase {
  final OnboardingSharedService _onboardingSharedService;

  IsOnboardingCompletedUseCase(this._onboardingSharedService);

  Future<bool> call() => _onboardingSharedService.isOnboardingCompleted();
}
