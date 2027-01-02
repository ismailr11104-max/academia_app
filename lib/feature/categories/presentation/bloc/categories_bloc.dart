import 'package:academia_app/feature/categories/domain/use_cases/get_categories_use_case.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_event.dart';
import 'package:academia_app/feature/categories/presentation/bloc/categories_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final GetCategoriesUseCase _getCategoriesUseCase;

  CategoriesBloc(this._getCategoriesUseCase)
    : super(const CategoriesInitial()) {
    on<GetCategoriesEvent>(_onGetCategories);
    on<SelectCategoryEvent>(_onSelectCategory);
  }

  Future<void> _onGetCategories(
    GetCategoriesEvent event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(const CategoriesLoading());

    final result = await _getCategoriesUseCase();

    result.fold((failure) => emit(CategoriesFailure(failure.message)), (
      categories,
    ) {
      emit(
        CategoriesSuccess(
          categories,
          selectedCategoryId: categories.isNotEmpty
              ? categories.first.id
              : null,
        ),
      );
    });
  }

  void _onSelectCategory(
    SelectCategoryEvent event,
    Emitter<CategoriesState> emit,
  ) {
    final currentState = state;

    if (currentState is CategoriesSuccess) {
      emit(
        CategoriesSuccess(
          currentState.categories,
          selectedCategoryId: event.categoryId,
        ),
      );
    }
  }
}
