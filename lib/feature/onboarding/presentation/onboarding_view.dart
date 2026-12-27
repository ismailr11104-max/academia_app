import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/feature/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:academia_app/feature/onboarding/presentation/widgets/onboarding_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  static const String onboardingRoute = 'onboarding';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingBloc(),
      child: const Scaffold(
        backgroundColor: ColorsApp.whiteColors,
        body: SafeArea(child: OnboardingBody()),
      ),
    );
  }
}
