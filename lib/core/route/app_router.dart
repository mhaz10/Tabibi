import 'package:flutter/material.dart';
import 'package:tabibi_app/core/route/routes.dart';
import 'package:tabibi_app/features/login/ui/login_view.dart';
import 'package:tabibi_app/features/onboarding/onboarding_view.dart';

class AppRouter {
  const AppRouter._();

  static Route generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingView());

      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginView());

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('No route defined for this path'),
            ),
          ),
        );
    }
  }
}
