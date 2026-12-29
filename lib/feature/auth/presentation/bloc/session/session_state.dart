import 'package:academia_app/core/entities/user_entities.dart';
import 'package:equatable/equatable.dart';

abstract class SessionState extends Equatable {
  const SessionState();

  @override
  List<Object?> get props => [];
}

class SessionInitial extends SessionState {}

class SessionLoading extends SessionState {}

class SessionAuthenticated extends SessionState {
  final UserEntities user;

  const SessionAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

class SessionUnauthenticated extends SessionState {}

class SessionFailure extends SessionState {
  final String message;

  const SessionFailure(this.message);

  @override
  List<Object?> get props => [message];
}
