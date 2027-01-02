import 'package:academia_app/feature/categories/presentation/bloc/categories_bloc.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_state.dart';
import 'package:academia_app/feature/home/presentation/widgets/categories/categories_section.dart';
import 'package:academia_app/feature/home/presentation/widgets/categories/category_courses_section.dart';
import 'package:academia_app/feature/home/presentation/widgets/courses/popular_courses_section.dart';
import 'package:academia_app/feature/home/presentation/widgets/home_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_header.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeHeader(),
          const SizedBox(height: 16),
          const HomeBanner(),
          const SizedBox(height: 28),
          BlocBuilder<CategoriesBloc, CategoriesState>(
            builder: (context, state) {
              final selectedCategoryId = state is CategoriesSuccess
                  ? state.selectedCategoryId
                  : null;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CategoriesSection(),
                  const SizedBox(height: 12),
                  CategoryCoursesSection(
                    selectedCategoryId: selectedCategoryId,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          const PopularCoursesSection(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
