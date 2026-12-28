import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/domain/repositories/social_auth_repository.dart';
import 'package:dartz/dartz.dart';

class SignInWithGoogleUseCase {
  final SocialAuthRepository _repository;

  SignInWithGoogleUseCase(this._repository);

  Future<Either<Failure, UserEntities>> call() {
    return _repository.signInWithGoogle();
  }
}
