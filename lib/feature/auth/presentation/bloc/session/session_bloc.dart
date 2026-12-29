import 'dart:async';

import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/feature/auth/domain/use_cases/auth_state_changes_use_case.dart';
import 'package:academia_app/feature/auth/domain/use_cases/sign_out_use_case.dart';
import 'package:academia_app/feature/auth/presentation/bloc/session/session_event.dart';
import 'package:academia_app/feature/auth/presentation/bloc/session/session_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SessionBloc extends Bloc<SessionEvent, SessionState> {
  final AuthStateChangesUseCase _authStateChangesUseCase;
  final SignOutUseCase _signOutUseCase;

  StreamSubscription<UserEntities?>? _authSubscription;

  SessionBloc({
    required this._authStateChangesUseCase,
    required this._signOutUseCase,
  }) : super(SessionInitial()) {
    on<SessionStarted>(_onSessionStarted);
    on<SessionAuthStateChanged>(_onAuthStateChanged);
    on<SessionSignOutRequested>(_onSignOutRequested);
    on<SessionErrorOccurred>(_onErrorOccurred);
  }

  void _onSessionStarted(SessionStarted event, Emitter<SessionState> emit) {
    emit(SessionLoading());

    _authSubscription?.cancel();

    _authSubscription = _authStateChangesUseCase().listen(
      (user) {
        add(SessionAuthStateChanged(user));
      },
      onError: (error) {
        add(SessionErrorOccurred(error.toString()));
      },
    );
  }

  void _onAuthStateChanged(
    SessionAuthStateChanged event,
    Emitter<SessionState> emit,
  ) {
    final user = event.user;

    if (user == null) {
      emit(SessionUnauthenticated());
    } else {
      emit(SessionAuthenticated(user));
    }
  }

  Future<void> _onSignOutRequested(
    SessionSignOutRequested event,
    Emitter<SessionState> emit,
  ) async {
    emit(SessionLoading());

    final result = await _signOutUseCase();

    result.fold(
      (failure) {
        emit(SessionFailure(failure.toString()));
      },
      (_) {
        // Firebase authStateChanges emits null after sign out.
      },
    );
  }

  void _onErrorOccurred(
    SessionErrorOccurred event,
    Emitter<SessionState> emit,
  ) {
    emit(SessionFailure(event.message));
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
