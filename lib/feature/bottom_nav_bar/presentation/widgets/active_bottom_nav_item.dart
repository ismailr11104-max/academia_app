import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:academia_app/feature/bottom_nav_bar/data/model/bottom_navigation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ActiveBottomNavItem extends StatelessWidget {
  final BottomNavigationModel item;

  const ActiveBottomNavItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: ColorsApp.primarySoft.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(20),
          ),
          child: SvgPicture.asset(
            item.selectedIcon,
            width: 22,
            height: 22,
            colorFilter: const ColorFilter.mode(
              ColorsApp.primary,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          item.title,
          style: TextStyleApp.semiBold12.copyWith(color: ColorsApp.primary),
        ),
      ],
    );
  }
}
