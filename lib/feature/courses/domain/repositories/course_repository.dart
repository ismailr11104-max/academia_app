import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/courses/domain/entities/course_entity.dart';
import 'package:dartz/dartz.dart';

abstract class CourseRepository {
  Future<Either<Failure, List<CourseEntity>>> getCourses();
}
