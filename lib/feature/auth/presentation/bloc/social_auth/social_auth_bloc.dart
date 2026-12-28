import 'package:academia_app/feature/auth/domain/use_cases/sign_in_with_facebook_usecase.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_in_with_google_usecase.dart';
import 'package:academia_app/feature/auth/presentation/bloc/social_auth/social_auth_event.dart';
import 'package:academia_app/feature/auth/presentation/bloc/social_auth/social_auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SocialAuthBloc extends Bloc<SocialAuthEvent, SocialAuthState> {
  final SignInWithGoogleUseCase _googleUseCase;
  final SignInWithFacebookUseCase _facebookUseCase;

  SocialAuthBloc({
    required SignInWithGoogleUseCase googleUseCase,
    required SignInWithFacebookUseCase facebookUseCase,
  }) : _googleUseCase = googleUseCase,
       _facebookUseCase = facebookUseCase,
       super(const SocialAuthInitial()) {
    on<GoogleSignInRequested>(_onGoogleSignInRequested);
    on<FacebookSignInRequested>(_onFacebookSignInRequested);
  }

  Future<void> _onGoogleSignInRequested(
    GoogleSignInRequested event,
    Emitter<SocialAuthState> emit,
  ) async {
    emit(const SocialAuthLoading());

    final result = await _googleUseCase();

    result.fold(
      (failure) => emit(SocialAuthFailure(failure.message)),
      (user) => emit(SocialAuthSuccess(user)),
    );
  }

  Future<void> _onFacebookSignInRequested(
    FacebookSignInRequested event,
    Emitter<SocialAuthState> emit,
  ) async {
    emit(const SocialAuthLoading());

    final result = await _facebookUseCase();

    result.fold(
      (failure) => emit(SocialAuthFailure(failure.message)),
      (user) => emit(SocialAuthSuccess(user)),
    );
  }
}
