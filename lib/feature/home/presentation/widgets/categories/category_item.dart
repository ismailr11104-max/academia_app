import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:academia_app/core/widgets/app_network_image.dart';
import 'package:academia_app/feature/categories/domain/entities/category_entity.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final CategoryEntity category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsApp.primarySoft.withValues(alpha: 0.5)
              : ColorsApp.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: ColorsApp.shadow,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 42,
              height: 42,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: AppNetworkImage(
                imageUrl: category.imageUrl,
                width: 32,
                height: 32,
              ),
            ),
            const SizedBox(width: 9),
            Text(
              category.name,
              style: TextStyleApp.semiBold12.copyWith(
                color: isSelected ? ColorsApp.primary : ColorsApp.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
