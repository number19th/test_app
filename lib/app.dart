import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:test_app/core/di/injection.dart';
import 'package:test_app/core/router/router.dart';
import 'package:test_app/core/router/router.gr.dart';
import 'package:test_app/features/index.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Test App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      routerConfig: AppRouter().config(),
    );
  }
}

@RoutePage()
class InitialPage extends StatelessWidget {
  const InitialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: getIt<OnboardingInteractor>().isOnboardingCompleted(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Navigate based on onboarding status
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (snapshot.data == true) {
            context.router.replace(const MainRoute());
          } else {
            context.router.replace(const OnboardingRoute());
          }
        });

        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}
