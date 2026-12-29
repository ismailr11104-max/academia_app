import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/domain/repositories/session_repository.dart';
import 'package:dartz/dartz.dart';

class SignOutUseCase {
  final SessionRepository _repository;

  SignOutUseCase(this._repository);

  Future<Either<Failure, Unit>> call() {
    return _repository.signOut();
  }
}
