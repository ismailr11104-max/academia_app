import 'package:academia_app/feature/auth/presentation/sign_in_view.dart';
import 'package:academia_app/feature/auth/presentation/sign_up_view.dart';
import 'package:academia_app/feature/bottom_nav_bar/presentation/main_navigation_view.dart';
import 'package:academia_app/feature/onboarding/presentation/onboarding_view.dart';
import 'package:flutter/material.dart';

Route<dynamic> onGenerateRoutes(RouteSettings setting) {
  switch (setting.name) {
    case SignInView.signInRoute:
      return MaterialPageRoute(builder: (context) => const SignInView());
    case OnboardingView.onboardingRoute:
      return MaterialPageRoute(builder: (context) => const OnboardingView());
    case MainNavigationView.mainNavigationRoute:
      return MaterialPageRoute(
        builder: (context) => const MainNavigationView(),
      );
    case SignUpView.signUpRoute:
      return MaterialPageRoute(builder: (context) => const SignUpView());
    default:
      return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}
