import 'package:academia_app/feature/courses/domain/entities/course_entity.dart';
import 'package:equatable/equatable.dart';

abstract class CoursesState extends Equatable {
  const CoursesState();

  @override
  List<Object?> get props => [];
}

class CoursesInitial extends CoursesState {
  const CoursesInitial();
}

class CoursesLoading extends CoursesState {
  const CoursesLoading();
}

class CoursesSuccess extends CoursesState {
  final List<CourseEntity> courses;

  const CoursesSuccess(this.courses);

  @override
  List<Object?> get props => [courses];
}

class CoursesFailure extends CoursesState {
  final String message;

  const CoursesFailure(this.message);

  @override
  List<Object?> get props => [message];
}
