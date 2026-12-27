import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: ColorsApp.border, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'أو',
            style: TextStyleApp.regular14.copyWith(
              color: ColorsApp.textSecondary,
            ),
          ),
        ),
        const Expanded(child: Divider(color: ColorsApp.border, thickness: 1)),
      ],
    );
  }
}
