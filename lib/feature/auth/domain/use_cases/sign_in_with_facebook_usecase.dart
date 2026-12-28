import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/domain/repositories/social_auth_repository.dart';
import 'package:dartz/dartz.dart';

class SignInWithFacebookUseCase {
  final SocialAuthRepository _repository;

  SignInWithFacebookUseCase(this._repository);

  Future<Either<Failure, UserEntities>> call() {
    return _repository.signInWithFacebook();
  }
}
