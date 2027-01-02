import 'package:academia_app/core/entities/user_entities.dart';
import 'package:academia_app/core/error/error_handler.dart';
import 'package:academia_app/core/error/failures.dart';
import 'package:academia_app/feature/auth/data/data_sources/session_data_source.dart';
import 'package:academia_app/feature/auth/domain/repositories/session_repository.dart';
import 'package:dartz/dartz.dart';

class SessionRepositoryImpl implements SessionRepository {
  final SessionDataSource _dataSource;

  SessionRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await _dataSource.signOut();
      return const Right(unit);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, UserEntities?>> getCurrentUser() async {
    try {
      final user = await _dataSource.getCurrentUser();
      return Right(user);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Stream<UserEntities?> authStateChanges() {
    return _dataSource.authStateChanges();
  }
}
