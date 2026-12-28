import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/domain/repositories/email_auth_repository.dart';
import 'package:dartz/dartz.dart';

class SignInUseCase {
  final EmailAuthRepository _repository;

  SignInUseCase(this._repository);

  Future<Either<Failure, UserEntities>> call({
    required String email,
    required String password,
  }) {
    return _repository.signIn(email: email, password: password);
  }
}
