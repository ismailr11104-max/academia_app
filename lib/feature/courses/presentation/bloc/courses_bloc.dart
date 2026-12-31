import 'package:academia_app/feature/courses/domain/use_cases/get_courses_usecase.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_event.dart';
import 'package:academia_app/feature/courses/presentation/bloc/courses_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoursesBloc extends Bloc<CoursesEvent, CoursesState> {
  final GetCoursesUseCase _getCoursesUseCase;

  CoursesBloc(this._getCoursesUseCase) : super(const CoursesInitial()) {
    on<GetCoursesEvent>(_onGetCourses);
  }

  Future<void> _onGetCourses(
    GetCoursesEvent event,
    Emitter<CoursesState> emit,
  ) async {
    emit(const CoursesLoading());

    final result = await _getCoursesUseCase();

    result.fold(
      (failure) => emit(CoursesFailure(failure.message)),
      (courses) => emit(CoursesSuccess(courses)),
    );
  }
}
