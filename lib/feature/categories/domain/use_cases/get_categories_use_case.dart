import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/categories/domain/entities/category_entity.dart';
import 'package:academia_app/feature/categories/domain/repositories/category_repository.dart';
import 'package:dartz/dartz.dart';

class GetCategoriesUseCase {
  final CategoryRepository _repository;

  GetCategoriesUseCase(this._repository);

  Future<Either<Failure, List<CategoryEntity>>> call() {
    return _repository.getCategories();
  }
}
