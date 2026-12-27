import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:academia_app/feature/onboarding/data/model/onboarding_model.dart';
import 'package:flutter/material.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPageItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            model.image,
            height: screenHeight * 0.38,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 36),
          Text(
            model.title,
            textAlign: TextAlign.center,
            style: TextStyleApp.bold24.copyWith(
              fontSize: 22,
              color: ColorsApp.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            model.description,
            textAlign: TextAlign.center,
            style: TextStyleApp.regular14.copyWith(
              height: 1.6,
              color: ColorsApp.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
