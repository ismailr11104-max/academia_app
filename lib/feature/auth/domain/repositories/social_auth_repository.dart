import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class SocialAuthRepository {
  Future<Either<Failure, UserEntities>> signInWithGoogle();
  Future<Either<Failure, UserEntities>> signInWithFacebook();
}
