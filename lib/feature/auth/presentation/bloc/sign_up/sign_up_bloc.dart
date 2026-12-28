import 'package:academia_app/feature/auth/domain/use_cases/sign_up_usecase.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_up/sign_up_event.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_up/sign_up_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final SignUpUseCase _signUpUseCase;

  SignUpBloc(this._signUpUseCase) : super(const SignUpInitial()) {
    on<SignUpRequested>(_onSignUpRequested);
  }

  Future<void> _onSignUpRequested(
    SignUpRequested event,
    Emitter<SignUpState> emit,
  ) async {
    emit(const SignUpLoading());

    final result = await _signUpUseCase(
      fullName: event.fullName,
      email: event.email,
      password: event.password,
    );

    result.fold(
      (failure) => emit(SignUpFailure(failure.message)),
      (user) => emit(SignUpSuccess(user)),
    );
  }
}
