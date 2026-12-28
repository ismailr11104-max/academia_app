import 'package:academia_app/feature/auth/domain/use_cases/sign_in_usecase.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_in/sign_in_event.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_in/sign_in_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final SignInUseCase _signInUseCase;

  SignInBloc(this._signInUseCase) : super(const SignInInitial()) {
    on<SignInRequested>(_onSignInRequested);
  }

  Future<void> _onSignInRequested(
    SignInRequested event,
    Emitter<SignInState> emit,
  ) async {
    emit(const SignInLoading());

    final result = await _signInUseCase(
      email: event.email,
      password: event.password,
    );

    result.fold(
      (failure) => emit(SignInFailure(failure.message)),
      (user) => emit(SignInSuccess(user)),
    );
  }
}
