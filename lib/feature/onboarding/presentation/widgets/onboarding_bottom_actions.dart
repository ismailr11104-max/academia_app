import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:flutter/material.dart';

class OnboardingBottomActions extends StatelessWidget {
  final bool isLastPage;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  const OnboardingBottomActions({
    super.key,
    required this.isLastPage,
    required this.onSkip,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (!isLastPage)
            TextButton(
              onPressed: onSkip,
              child: Text(
                'تخطي',
                style: TextStyleApp.medium14.copyWith(
                  fontSize: 15,
                  color: ColorsApp.textSecondary,
                ),
              ),
            )
          else
            const SizedBox.shrink(),

          SizedBox(
            height: 48,
            width: 110,
            child: ElevatedButton(
              onPressed: onNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsApp.primary,
                foregroundColor: ColorsApp.whiteColors,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                isLastPage ? 'ابدأ' : 'التالي',
                style: TextStyleApp.bold16.copyWith(
                  fontSize: 15,
                  color: ColorsApp.whiteColors,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
