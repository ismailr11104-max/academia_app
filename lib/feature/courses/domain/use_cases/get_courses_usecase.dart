import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/courses/domain/entities/course_entity.dart';
import 'package:academia_app/feature/courses/domain/repositories/course_repository.dart';
import 'package:dartz/dartz.dart';

class GetCoursesUseCase {
  final CourseRepository _repository;

  GetCoursesUseCase(this._repository);

  Future<Either<Failure, List<CourseEntity>>> call() {
    return _repository.getCourses();
  }
}
