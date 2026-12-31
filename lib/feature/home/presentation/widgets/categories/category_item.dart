import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:academia_app/feature/categories/domain/entities/category_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CategoryItem extends StatelessWidget {
  final CategoryEntity category;

  const CategoryItem({super.key, required this.category});

  Widget _fallbackIcon() {
    return const Icon(
      Icons.category_outlined,
      color: ColorsApp.primary,
      size: 19,
    );
  }

  @override
  Widget build(BuildContext context) {
    final url = category.imageUrl?.trim();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: ColorsApp.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorsApp.border),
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
            width: 32,
            height: 32,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: ColorsApp.primarySoft.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(10),
            ),
            child: (url == null || url.isEmpty)
                ? _fallbackIcon()
                : SvgPicture.network(
                    url,
                    fit: BoxFit.contain,
                    placeholderBuilder: (_) => _fallbackIcon(),
                    errorBuilder: (_, __, ___) => _fallbackIcon(),
                  ),
          ),
          const SizedBox(width: 9),
          Text(
            category.name,
            style: TextStyleApp.semiBold12.copyWith(
              color: ColorsApp.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
