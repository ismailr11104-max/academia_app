import 'package:academia_app/feature/courses/domain/entities/course_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CourseModel extends CourseEntity {
  const CourseModel({
    required super.id,
    required super.categoryId,
    required super.title,
    required super.description,
    required super.durationInMinutes,
    required super.instructorId,
    required super.instructorName,
    required super.isBestSeller,
    required super.isPublished,
    required super.lessonsCount,
    required super.level,
    required super.price,
    required super.rating,
    required super.studentsCount,
    super.thumbnailUrl,
    required super.createdAt,
    required super.updatedAt,
    required super.whatYouWillLearn,
  });

  factory CourseModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data()!;

    return CourseModel(
      id: document.id,
      categoryId: data['categoryId'] as String,
      title: data['title'] as String,
      description: data['description'] as String,
      durationInMinutes: (data['durationInMinutes'] as num).toInt(),
      instructorId: data['instructorId'] as String,
      instructorName: data['instructorName'] as String,
      isBestSeller: data['isBestSeller'] as bool,
      isPublished: data['isPublished'] as bool,
      lessonsCount: (data['lessonsCount'] as num).toInt(),
      level: data['level'] as String,
      price: (data['price'] as num).toDouble(),
      rating: (data['rating'] as num).toDouble(),
      studentsCount: (data['studentsCount'] as num).toInt(),
      thumbnailUrl: data['thumbnailUrl'] as String?,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      whatYouWillLearn: List<String>.from(data['whatYouWillLearn'] ?? []),
    );
  }

  factory CourseModel.fromMap(Map<String, dynamic> data) {
    return CourseModel(
      id: data['id'] as String,
      categoryId: data['categoryId'] as String,
      title: data['title'] as String,
      description: data['description'] as String,
      durationInMinutes: (data['durationInMinutes'] as num).toInt(),
      instructorId: data['instructorId'] as String,
      instructorName: data['instructorName'] as String,
      isBestSeller: data['isBestSeller'] as bool,
      isPublished: data['isPublished'] as bool,
      lessonsCount: (data['lessonsCount'] as num).toInt(),
      level: data['level'] as String,
      price: (data['price'] as num).toDouble(),
      rating: (data['rating'] as num).toDouble(),
      studentsCount: (data['studentsCount'] as num).toInt(),
      thumbnailUrl: data['thumbnailUrl'] as String?,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      whatYouWillLearn: List<String>.from(data['whatYouWillLearn'] ?? []),
    );
  }
}
