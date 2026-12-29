import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/domain/repositories/session_repository.dart';
import 'package:dartz/dartz.dart';

class GetCurrentUserUseCase {
  final SessionRepository _repository;

  GetCurrentUserUseCase(this._repository);

  Future<Either<Failure, UserEntities?>> call() {
    return _repository.getCurrentUser();
  }
}
