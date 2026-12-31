import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/image_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:flutter/material.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [ColorsApp.primary, ColorsApp.primaryAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: ColorsApp.white.withValues(alpha: 0.20),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'عرض خاص',
                    style: TextStyleApp.semiBold10.copyWith(
                      color: ColorsApp.white,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'ابدأ تعلم شيء جديد',
                  style: TextStyleApp.bold18.copyWith(color: ColorsApp.white),
                ),
                const SizedBox(height: 5),
                Text(
                  'اكتشف دورات تساعدك على بناء مستقبلك',
                  style: TextStyleApp.regular12.copyWith(
                    fontSize: 10,
                    color: ColorsApp.white,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: ColorsApp.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'استكشف الدورات',
                    style: TextStyleApp.bold12.copyWith(
                      fontSize: 11,
                      color: ColorsApp.primaryAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Image.asset(ImageApp.imageBanner, width: 172, height: 172),
          ),
        ],
      ),
    );
  }
}
