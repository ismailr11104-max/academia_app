import 'package:academia_app/feature/bottom_nav_bar/data/model/bottom_navigation_model.dart';
import 'package:flutter/material.dart';

import 'active_bottom_nav_item.dart';
import 'inactive_bottom_nav_item.dart';

class BottomNavItem extends StatelessWidget {
  final BottomNavigationModel item;
  final bool isSelected;
  final VoidCallback onTap;

  const BottomNavItem({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: isSelected
            ? ActiveBottomNavItem(key: const ValueKey('active'), item: item)
            : InactiveBottomNavItem(
                key: const ValueKey('inactive'),
                item: item,
              ),
      ),
    );
  }
}
