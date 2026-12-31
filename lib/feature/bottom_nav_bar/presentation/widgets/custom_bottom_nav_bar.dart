import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/feature/bottom_nav_bar/data/model/bottom_navigation_model.dart';
import 'package:flutter/material.dart';

import 'bottom_nav_item.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: ColorsApp.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: ColorsApp.shadow,
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              bottomNavigationItems.length,
              (index) => Expanded(
                child: BottomNavItem(
                  item: bottomNavigationItems[index],
                  isSelected: currentIndex == index,
                  onTap: () => onItemSelected(index),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
