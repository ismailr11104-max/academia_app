import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final String id;
  final String name;
  final String? imageUrl;
  final int coursesCount;
  final bool isActive;
  final DateTime? createdAt;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.coursesCount,
    required this.isActive,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    imageUrl,
    coursesCount,
    isActive,
    createdAt,
  ];
}
