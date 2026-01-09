import 'package:auto_route/auto_route.dart';
import 'package:test_app/core/di/injection.dart';
import 'package:test_app/core/router/router.gr.dart';
import 'package:test_app/features/index.dart';

class UnsubscriptionGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    await getIt.allReady();
    final subscriptionInteractor = getIt<SubscriptionInteractor>();
    final expiryDate = await subscriptionInteractor.getSubscription();

    // Check if subscription exists and is not expired
    final hasActiveSubscription = expiryDate != null && expiryDate.isAfter(DateTime.now());

    if (hasActiveSubscription) {
      // Subscription is active, redirect to main page
      resolver.redirect(const MainRoute());
    } else {
      // No active subscription, allow navigation to paywall
      resolver.next(true);
    }
  }
}
