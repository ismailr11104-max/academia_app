import 'package:academia_app/core/widgets/courses_horizontal_list.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_bloc.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PopularCoursesSection extends StatelessWidget {
  const PopularCoursesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'الدورات الشائعة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF25264B),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'عرض الكل',
                style: TextStyle(fontSize: 11, color: Color(0xFF6567ED)),
              ),
            ),
          ],
        ),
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
                  .where((course) => course.isBestSeller)
                  .toList();

              return CoursesHorizontalList(
                courses: courses,
                emptyMessage: 'لا توجد دورات شائعة حالياً',
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
