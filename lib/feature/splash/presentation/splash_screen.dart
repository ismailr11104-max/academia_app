import 'package:academia_app/core/services/local_storage_service/shared_preferences.dart';
import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/image_app.dart';
import 'package:academia_app/feature/auth/presentation/sign_in_view.dart';
import 'package:academia_app/feature/bottom_nav_bar/presentation/main_navigation_view.dart';
import 'package:academia_app/feature/onboarding/presentation/onboarding_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Transform.scale(
            scale: 1.25,
            child: SvgPicture.asset(
              ImageApp.splashBackground,
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    ImageApp.logoApp,
                    width: 115,
                    height: 115,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Academia',
                  style: TextStyle(
                    color: ColorsApp.whiteColors,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final bool isOnboardingSeen =
        PrefsManager().getBool('onboarding_seen') ?? false;

    final bool isLoggedIn = PrefsManager().getBool('is_logged_in') ?? false;

    if (!isOnboardingSeen) {
      Navigator.of(context)
          .pushReplacementNamed(OnboardingView.onboardingRoute);
    } else if (!isLoggedIn) {
      Navigator.of(context).pushReplacementNamed(SignInView.signInRoute);
    } else {
      Navigator.of(context)
          .pushReplacementNamed(MainNavigationView.mainNavigationRoute);
    }
  }
}
