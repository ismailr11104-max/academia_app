import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class EmailAuthRepository {
  Future<Either<Failure, UserEntities>> signIn({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntities>> signUp({
    required String fullName,
    required String email,
    required String password,
  });
}
