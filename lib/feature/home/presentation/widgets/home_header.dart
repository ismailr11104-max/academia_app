import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 25,
          backgroundColor: ColorsApp.white,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'صباح الخير،',
                style: TextStyleApp.regular12.copyWith(
                  color: ColorsApp.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'أحمد محمد',
                style: TextStyleApp.bold16.copyWith(
                  color: ColorsApp.textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'هيا نواصل التعلم اليوم!',
                style: TextStyleApp.regular12.copyWith(
                  fontSize: 11,
                  color: ColorsApp.textSecondary,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: ColorsApp.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              const Center(
                child: Icon(
                  Icons.notifications_none_rounded,
                  size: 25,
                  color: ColorsApp.textPrimary,
                ),
              ),
              Positioned(
                top: 5,
                right: 5,
                child: Container(
                  width: 17,
                  height: 17,
                  decoration: const BoxDecoration(
                    color: ColorsApp.error,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '3',
                      style: TextStyleApp.bold12.copyWith(
                        fontSize: 10,
                        color: ColorsApp.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
