import 'package:academia_app/core/error/error_handler.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/courses/data/data_sources/remote/course_remote_data_source.dart';
import 'package:academia_app/feature/courses/domain/entities/course_entity.dart';
import 'package:academia_app/feature/courses/domain/repositories/course_repository.dart';
import 'package:dartz/dartz.dart';

class CourseRepositoryImpl implements CourseRepository {
  final CourseRemoteDataSource _remoteDataSource;

  CourseRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<CourseEntity>>> getCourses() async {
    try {
      final courses = await _remoteDataSource.getCourses();
      return Right(courses);
    } catch (error, stackTrace) {
      return Left(ErrorHandler.handle(error));
    }
  }
}
