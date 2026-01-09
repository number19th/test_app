import 'package:auto_route/auto_route.dart';
import 'package:test_app/core/router/index.dart';

import 'router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: InitialRoute.page, initial: true),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: MainRoute.page, guards: [SubscriptionGuard()]),
    AutoRoute(page: PaywallRoute.page, guards: [UnsubscriptionGuard()]),
  ];
}
