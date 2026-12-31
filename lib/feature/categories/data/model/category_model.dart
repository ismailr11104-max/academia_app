import 'package:academia_app/core/utils/date_time_parser.dart';
import 'package:academia_app/feature/categories/domain/entities/category_entity.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.name,
    super.imageUrl,
    required super.coursesCount,
    required super.isActive,
    super.createdAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String?,
      coursesCount: (json['coursesCount'] as num?)?.toInt() ?? 0,
      isActive: json['isActive'] as bool? ?? false,
      createdAt: DateTimeParser.parse(json['createdAt']),
    );
  }
}
