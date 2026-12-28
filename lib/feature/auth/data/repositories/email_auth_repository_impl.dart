import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/error_handler.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/data/data_sources/email_auth_datasource.dart';
import 'package:academia_app/feature/auth/domain/repositories/email_auth_repository.dart';
import 'package:dartz/dartz.dart';

class EmailAuthRepositoryImpl implements EmailAuthRepository {
  final EmailAuthDataSource _dataSource;

  EmailAuthRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, UserEntities>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _dataSource.signIn(email: email, password: password);
      return Right(user);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, UserEntities>> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final user = await _dataSource.signUp(
        fullName: fullName,
        email: email,
        password: password,
      );

      return Right(user);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }
}
