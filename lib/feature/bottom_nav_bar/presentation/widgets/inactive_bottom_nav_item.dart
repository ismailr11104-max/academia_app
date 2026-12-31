import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:academia_app/feature/bottom_nav_bar/data/model/bottom_navigation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class InactiveBottomNavItem extends StatelessWidget {
  final BottomNavigationModel item;

  const InactiveBottomNavItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: SvgPicture.asset(
            item.unSelectedIcon,
            width: 22,
            height: 22,
            colorFilter: const ColorFilter.mode(
              ColorsApp.textSecondary,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          item.title,
          style: TextStyleApp.regular12.copyWith(
            color: ColorsApp.textSecondary,
          ),
        ),
      ],
    );
  }
}
