// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/index.dart' as _i551;
import '../../features/onboarding/data/service/shared.dart' as _i499;
import '../../features/onboarding/domain/interactor/interactor.dart' as _i225;
import '../../features/onboarding/domain/usecases/is_onboarding_completed.dart'
    as _i183;
import '../../features/onboarding/domain/usecases/set_onboarding_completed.dart'
    as _i1055;
import '../../features/subscription/data/service/shared.dart' as _i924;
import '../../features/subscription/domain/interactors/interactor.dart'
    as _i754;
import '../../features/subscription/domain/usecases/add_subscription.dart'
    as _i21;
import '../../features/subscription/domain/usecases/cancel_subscription.dart'
    as _i225;
import '../../features/subscription/domain/usecases/get_subscription.dart'
    as _i646;
import 'third_patry_deps_module.dart' as _i578;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final thirdPartyDepsModule = _$ThirdPartyDepsModule();
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => thirdPartyDepsModule.provideSharedPreferences(),
      preResolve: true,
    );
    gh.lazySingleton<_i924.SubscriptionSharedService>(
      () => _i924.SubscriptionSharedServiceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i499.OnboardingSharedService>(
      () => _i499.OnboardingSharedServiceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i225.CancelSubscription>(
      () => _i225.CancelSubscription(gh<_i551.SubscriptionSharedService>()),
    );
    gh.factory<_i183.IsOnboardingCompletedUseCase>(
      () => _i183.IsOnboardingCompletedUseCase(
        gh<_i551.OnboardingSharedService>(),
      ),
    );
    gh.factory<_i1055.SetOnboardingCompletedUseCase>(
      () => _i1055.SetOnboardingCompletedUseCase(
        gh<_i551.OnboardingSharedService>(),
      ),
    );
    gh.lazySingleton<_i225.OnboardingInteractor>(
      () => _i225.OnboardingInteractorImpl(
        gh<_i551.SetOnboardingCompletedUseCase>(),
        gh<_i551.IsOnboardingCompletedUseCase>(),
      ),
    );
    gh.factory<_i646.GetSubscriptionUseCase>(
      () => _i646.GetSubscriptionUseCase(gh<_i551.SubscriptionSharedService>()),
    );
    gh.factory<_i21.AddSubscriptionUseCase>(
      () => _i21.AddSubscriptionUseCase(gh<_i551.SubscriptionSharedService>()),
    );
    gh.lazySingleton<_i754.SubscriptionInteractor>(
      () => _i754.SubscriptionInteractorImpl(
        gh<_i551.AddSubscriptionUseCase>(),
        gh<_i551.GetSubscriptionUseCase>(),
        gh<_i551.CancelSubscription>(),
      ),
    );
    return this;
  }
}

class _$ThirdPartyDepsModule extends _i578.ThirdPartyDepsModule {}
