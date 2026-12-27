import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyleApp.bold28.copyWith(color: ColorsApp.textPrimary),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: TextStyleApp.regular14.copyWith(
            color: ColorsApp.textSecondary,
          ),
        ),
      ],
    );
  }
}
