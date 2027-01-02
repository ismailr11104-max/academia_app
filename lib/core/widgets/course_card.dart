import 'package:academia_app/core/widgets/app_network_image.dart';
import 'package:academia_app/feature/courses/domain/entities/course_entity.dart';
import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  final CourseEntity course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 215,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AppNetworkImage(
                  imageUrl: course.thumbnailUrl,
                  width: double.infinity,
                  height: 112,
                ),
              ),
              if (course.isBestSeller)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6567ED),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'الأكثر مبيعاً',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            course.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF25264B),
            ),
          ),

          const SizedBox(height: 5),
          Text(
            course.instructorName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),

          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: Color(0xFFFFB800),
                size: 15,
              ),
              const SizedBox(width: 3),
              Text(
                course.rating.toStringAsFixed(1),
                style: const TextStyle(fontSize: 10),
              ),
              const Spacer(),
              const Icon(
                Icons.access_time_rounded,
                size: 13,
                color: Colors.grey,
              ),
              const SizedBox(width: 3),
              Text(
                '${course.durationInMinutes ~/ 60} ساعة',
                style: const TextStyle(fontSize: 9, color: Colors.grey),
              ),
              const SizedBox(width: 8),
              Text(
                '${course.lessonsCount} درس',
                style: const TextStyle(fontSize: 9, color: Colors.grey),
              ),
            ],
          ),

          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$${course.price.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6567ED),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  color: Color(0xFFF0F0FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: Color(0xFF6567ED),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
