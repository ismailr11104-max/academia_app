import 'package:academia_app/core/widgets/courses_horizontal_list.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_bloc.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryCoursesSection extends StatelessWidget {
  final String? selectedCategoryId;

  const CategoryCoursesSection({super.key, required this.selectedCategoryId});

  @override
  Widget build(BuildContext context) {
    if (selectedCategoryId == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),

        BlocBuilder<CoursesBloc, CoursesState>(
          builder: (context, state) {
            if (state is CoursesLoading) {
              return const SizedBox(
                height: 255,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (state is CoursesFailure) {
              return SizedBox(
                height: 255,
                child: Center(child: Text(state.message)),
              );
            }

            if (state is CoursesSuccess) {
              final courses = state.courses
                  .where((course) => course.categoryId == selectedCategoryId)
                  .toList();

              return CoursesHorizontalList(
                courses: courses,
                emptyMessage: 'لا توجد دورات في هذا التصنيف حالياً',
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
