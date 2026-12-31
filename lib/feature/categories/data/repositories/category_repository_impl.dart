import 'package:academia_app/core/error/error_handler.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/categories/data/data_sources/remote/category_remote_data_source.dart';
import 'package:academia_app/feature/categories/domain/entities/category_entity.dart';
import 'package:academia_app/feature/categories/domain/repositories/category_repository.dart';
import 'package:dartz/dartz.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource _remoteDataSource;

  CategoryRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<CategoryEntity>>> getCategories() async {
    try {
      final categories = await _remoteDataSource.getCategories();

      return Right(categories);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }
}
