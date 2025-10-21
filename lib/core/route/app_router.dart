import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tabibi_app/core/route/routes.dart';
import 'package:tabibi_app/features/login/ui/login_view.dart';
import 'package:tabibi_app/features/onboarding/onboarding_view.dart';
import 'package:tabibi_app/features/signup/logic/signup_cubit.dart';
import 'package:tabibi_app/features/signup/ui/signup_view.dart';

import '../../features/home/ui/home_view.dart';
import '../../features/login/logic/login_cubit.dart';
import '../di/dependency_injection.dart';

class AppRouter {
  const AppRouter._();

  static Route generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingView());

      case Routes.login:
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => getIt<LoginCubit>(),
              child: LoginView(),
            ));

      case Routes.signup:
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => getIt<SignupCubit>(),
              child: SignupView(),
            ));

      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeView());

      default:
        return MaterialPageRoute(
          builder: (_) =>
          const Scaffold(
            body: Center(
              child: Text('No route defined for this path'),
            ),
          ),
        );
    }
  }
}
