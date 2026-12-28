import 'package:academia_app/core/entities/user_entities.dart';
import 'package:equatable/equatable.dart';

abstract class SocialAuthState extends Equatable {
  const SocialAuthState();

  @override
  List<Object?> get props => [];
}

class SocialAuthInitial extends SocialAuthState {
  const SocialAuthInitial();
}

class SocialAuthLoading extends SocialAuthState {
  const SocialAuthLoading();
}

class SocialAuthSuccess extends SocialAuthState {
  final UserEntities user;

  const SocialAuthSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class SocialAuthFailure extends SocialAuthState {
  final String message;

  const SocialAuthFailure(this.message);

  @override
  List<Object?> get props => [message];
}
