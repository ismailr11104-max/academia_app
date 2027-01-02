import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_bloc.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_event.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'categories_list.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'استكشف التصنيفات',
          style: TextStyleApp.bold16.copyWith(color: ColorsApp.textPrimary),
        ),
        const SizedBox(height: 14),

        BlocBuilder<CategoriesBloc, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const SizedBox(
                height: 65,
                child: Center(
                  child: CircularProgressIndicator(color: ColorsApp.primary),
                ),
              );
            }

            if (state is CategoriesFailure) {
              return SizedBox(
                height: 75,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.message,
                        style: TextStyleApp.regular12.copyWith(
                          color: ColorsApp.error,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.read<CategoriesBloc>().add(
                            const GetCategoriesEvent(),
                          );
                        },
                        child: Text(
                          'إعادة المحاولة',
                          style: TextStyleApp.semiBold12.copyWith(
                            color: ColorsApp.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state is CategoriesSuccess) {
              if (state.categories.isEmpty) {
                return SizedBox(
                  height: 65,
                  child: Center(
                    child: Text(
                      'لا توجد تصنيفات حالياً',
                      style: TextStyleApp.regular12.copyWith(
                        color: ColorsApp.textSecondary,
                      ),
                    ),
                  ),
                );
              }

              return CategoriesList(
                categories: state.categories,
                selectedCategoryId: state.selectedCategoryId,
                onCategorySelected: (categoryId) {
                  context.read<CategoriesBloc>().add(
                    SelectCategoryEvent(categoryId),
                  );
                },
              );
            }

            return const SizedBox(
              height: 65,
              child: Center(
                child: CircularProgressIndicator(color: ColorsApp.primary),
              ),
            );
          },
        ),
      ],
    );
  }
}
