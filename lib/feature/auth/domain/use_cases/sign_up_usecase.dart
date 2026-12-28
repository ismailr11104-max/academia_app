import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/domain/repositories/email_auth_repository.dart';
import 'package:dartz/dartz.dart';

class SignUpUseCase {
  final EmailAuthRepository _repository;

  SignUpUseCase(this._repository);

  Future<Either<Failure, UserEntities>> call({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _repository.signUp(
      fullName: fullName,
      email: email,
      password: password,
    );
  }
}
