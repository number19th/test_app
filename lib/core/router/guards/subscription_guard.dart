import 'package:auto_route/auto_route.dart';
import 'package:test_app/core/di/injection.dart';
import 'package:test_app/core/router/router.gr.dart';
import 'package:test_app/features/index.dart';

class SubscriptionGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    await getIt.allReady();
    final subscriptionInteractor = getIt<SubscriptionInteractor>();
    final expiryDate = await subscriptionInteractor.getSubscription();

    // Check if subscription exists and is not expired
    final hasActiveSubscription = expiryDate != null && expiryDate.isAfter(DateTime.now());

    if (hasActiveSubscription) {
      // Subscription is active, allow navigation
      resolver.next(true);
    } else {
      // No active subscription, redirect to paywall
      resolver.redirect(PaywallRoute());
    }
  }
}
