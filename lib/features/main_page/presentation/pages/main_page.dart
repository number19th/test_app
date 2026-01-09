import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:test_app/core/di/injection.dart';
import 'package:test_app/core/router/router.gr.dart';
import 'package:test_app/features/index.dart';

@RoutePage()
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Main Page'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home, size: 100, color: Colors.blue),
            const SizedBox(height: 32),
            const Text('Welcome to Main Page', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Text('This is the main page of the application', style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 48),

            FutureBuilder(
              future: getIt<SubscriptionInteractor>().getSubscription(),
              builder: (context, snapshot) => snapshot.hasData
                  ? Text(
                      'Current subscription expiry: ${DateFormat('yyyy-MM-dd HH:mm').format(snapshot.data!)}',
                      style: const TextStyle(fontSize: 16),
                    )
                  : const CircularProgressIndicator(),
            ),
            ElevatedButton.icon(
              onPressed: () {
                getIt<SubscriptionInteractor>().cancelSubscription();
                context.router.replace(const PaywallRoute());
              },
              icon: const Icon(Icons.workspace_premium),
              label: const Text('Go to Paywall'),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
