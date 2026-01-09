import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:test_app/core/di/injection.dart';
import 'package:test_app/core/router/router.gr.dart';
import 'package:test_app/features/index.dart';

@RoutePage()
class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Premium Subscription'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),

              // Icon
              const Icon(Icons.workspace_premium, size: 100, color: Colors.amber),

              const SizedBox(height: 32),

              // Title
              const Text(
                'Unlock Premium Features',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              // Description
              const Text(
                'Get access to all premium features and enjoy the full experience',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 48),

              // Features list
              _buildFeatureItem(Icons.check_circle, 'Ad-free experience'),
              const SizedBox(height: 12),
              _buildFeatureItem(Icons.check_circle, 'Unlimited access'),
              const SizedBox(height: 12),
              _buildFeatureItem(Icons.check_circle, 'Priority support'),
              const SizedBox(height: 12),
              _buildFeatureItem(Icons.check_circle, 'Exclusive content'),

              const Spacer(),

              // Subscribe button
              ElevatedButton(
                onPressed: () {
                  // TODO: Implement subscription logic
                  _handleSubscribeMonth(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'Subscribe Now for \$9.99/month',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  _handleSubscribeYear(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'Subscribe Now for \$99.99/year',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.green, size: 24),
        const SizedBox(width: 12),
        Text(text, style: const TextStyle(fontSize: 16)),
      ],
    );
  }

  Future _handleSubscribeMonth(BuildContext context) async {
    // TODO: Implement subscription logic
    // For demo purposes, simulate successful subscription
    await getIt<SubscriptionInteractor>().addSubscription(DateTime.now().add(Duration(days: 30)));
    if (!context.mounted) {
      return;
    }
    context.router.replace(const MainRoute());

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Subscription activated for month!'), backgroundColor: Colors.green));
  }

  Future _handleSubscribeYear(BuildContext context) async {
    // TODO: Implement subscription logic
    // For demo purposes, simulate successful subscription
    await getIt<SubscriptionInteractor>().addSubscription(DateTime.now().add(Duration(days: 365)));
    if (!context.mounted) {
      return;
    }
    context.router.replace(const MainRoute());

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Subscription activated for year!'), backgroundColor: Colors.green));
  }
}
