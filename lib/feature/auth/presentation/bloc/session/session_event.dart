import 'package:academia_app/core/entities/user_entities.dart';
import 'package:equatable/equatable.dart';

abstract class SessionEvent extends Equatable {
  const SessionEvent();

  @override
  List<Object?> get props => [];
}

class SessionStarted extends SessionEvent {}

class SessionSignOutRequested extends SessionEvent {}

class SessionAuthStateChanged extends SessionEvent {
  final UserEntities? user;

  const SessionAuthStateChanged(this.user);

  @override
  List<Object?> get props => [user];
}

class SessionErrorOccurred extends SessionEvent {
  final String message;

  const SessionErrorOccurred(this.message);

  @override
  List<Object?> get props => [message];
}
