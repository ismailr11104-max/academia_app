import 'package:academia_app/core/widgets/course_card.dart';
import 'package:academia_app/feature/courses/domain/entities/course_entity.dart';
import 'package:flutter/material.dart';

class CoursesHorizontalList extends StatelessWidget {
  final List<CourseEntity> courses;
  final String emptyMessage;

  const CoursesHorizontalList({
    super.key,
    required this.courses,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (courses.isEmpty) {
      return SizedBox(height: 100, child: Center(child: Text(emptyMessage)));
    }

    return SizedBox(
      height: 255,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: courses.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return CourseCard(course: courses[index]);
        },
      ),
    );
  }
}
