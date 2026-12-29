import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/feature/auth/domain/repositories/session_repository.dart';

class AuthStateChangesUseCase {
  final SessionRepository _repository;

  AuthStateChangesUseCase(this._repository);

  Stream<UserEntities?> call() {
    return _repository.authStateChanges();
  }
}
