import 'package:equatable/equatable.dart';

class CourseEntity extends Equatable {
  final String id;
  final String categoryId;
  final String title;
  final String description;
  final int durationInMinutes;
  final String instructorId;
  final String instructorName;
  final bool isPublished;
  final int lessonsCount;
  final String level;
  final double price;
  final double rating;
  final int studentsCount;
  final String? thumbnailUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> whatYouWillLearn;
  static const int bestSellerMinimumStudents = 30;

  bool get isBestSeller => studentsCount >= bestSellerMinimumStudents;

  const CourseEntity({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.durationInMinutes,
    required this.instructorId,
    required this.instructorName,
    required this.isPublished,
    required this.lessonsCount,
    required this.level,
    required this.price,
    required this.rating,
    required this.studentsCount,
    this.thumbnailUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.whatYouWillLearn,
  });

  @override
  List<Object?> get props => [
    id,
    categoryId,
    title,
    description,
    durationInMinutes,
    instructorId,
    instructorName,
    isPublished,
    lessonsCount,
    level,
    price,
    rating,
    studentsCount,
    thumbnailUrl,
    createdAt,
    updatedAt,
    whatYouWillLearn,
  ];
}
