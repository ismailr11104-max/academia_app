import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/categories/domain/entities/category_entity.dart';
import 'package:dartz/dartz.dart';

abstract class CategoryRepository {
  Future<Either<Failure, List<CategoryEntity>>> getCategories();
}
