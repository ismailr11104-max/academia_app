import 'package:equatable/equatable.dart';

abstract class SocialAuthEvent extends Equatable {
  const SocialAuthEvent();

  @override
  List<Object?> get props => [];
}

class GoogleSignInRequested extends SocialAuthEvent {
  const GoogleSignInRequested();
}

class FacebookSignInRequested extends SocialAuthEvent {
  const FacebookSignInRequested();
}
