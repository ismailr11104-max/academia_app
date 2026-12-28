import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/error_handler.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/data/data_sources/social_auth_datasource.dart';
import 'package:academia_app/feature/auth/domain/repositories/social_auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';

class SocialAuthRepositoryImpl implements SocialAuthRepository {
  final SocialAuthDataSource _dataSource;

  SocialAuthRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, UserEntities>> signInWithGoogle() async {
    try {
      final user = await _dataSource.signInWithGoogle();

      return Right(user);
    } catch (error, stackTrace) {
      debugPrint('Google Sign-In Error: $error');
      debugPrintStack(stackTrace: stackTrace);
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntities>> signInWithFacebook() async {
    try {
      final user = await _dataSource.signInWithFacebook();
      return Right(user);
    } catch (error, stackTrace) {
      debugPrint('Facebook Sign-In Error: $error');
      debugPrintStack(stackTrace: stackTrace);
      return Left(ErrorHandler.handle(error));
    }
  }
}
