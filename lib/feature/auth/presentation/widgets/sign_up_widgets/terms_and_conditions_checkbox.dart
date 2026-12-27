import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:flutter/material.dart';

class TermsAndConditionsCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final VoidCallback? onTermsTap;

  const TermsAndConditionsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.onTermsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: value,
            activeColor: ColorsApp.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            side: const BorderSide(color: ColorsApp.border, width: 1.5),
            onChanged: onChanged,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'أوافق على ',
          style: TextStyleApp.regular14.copyWith(
            color: ColorsApp.textSecondary,
          ),
        ),
        GestureDetector(
          onTap: onTermsTap,
          child: Text(
            'الشروط والأحكام',
            style: TextStyleApp.medium14.copyWith(color: ColorsApp.primary),
          ),
        ),
      ],
    );
  }
}
