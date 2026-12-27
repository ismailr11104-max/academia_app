import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:flutter/material.dart';

class AuthSwitchPrompt extends StatelessWidget {
  final String questionText;
  final String actionText;
  final VoidCallback onTap;

  const AuthSwitchPrompt({
    super.key,
    required this.questionText,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$questionText ',
          style: TextStyleApp.regular14.copyWith(
            color: ColorsApp.textSecondary,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            actionText,
            style: TextStyleApp.bold16.copyWith(
              fontSize: 14,
              color: ColorsApp.primary,
            ),
          ),
        ),
      ],
    );
  }
}
