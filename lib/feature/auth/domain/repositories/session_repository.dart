import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class SessionRepository {
  Future<Either<Failure, Unit>> signOut();

  Future<Either<Failure, UserEntities?>> getCurrentUser();

  Stream<UserEntities?> authStateChanges();
}
