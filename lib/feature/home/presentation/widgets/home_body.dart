import 'package:academia_app/feature/home/presentation/widgets/categories/categories_section.dart';
import 'package:academia_app/feature/home/presentation/widgets/home_banner.dart';
import 'package:flutter/material.dart';

import 'home_header.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeHeader(),
          SizedBox(height: 16),
          HomeBanner(),
          SizedBox(height: 28),
          CategoriesSection(),
          SizedBox(height: 24),
        ],
      ),
    );
  }
}
