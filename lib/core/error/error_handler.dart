import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'exceptions.dart';
import 'failures.dart';
import '../utils/error_messages.dart';

class ErrorHandler {
  ErrorHandler._();

  static Failure handle(Object error) {
    if (error is FirebaseAuthException) {
      return _handleAuthError(error);
    }

    if (error is FirebaseException) {
      return _handleFirebaseError(error);
    }

    if (error is SocketException ||
        error is TimeoutException) {
      return const NetworkFailure(ErrorMessages.network);
    }

    if (error is NetworkException) {
      return NetworkFailure(error.message);
    }

    if (error is ServerException) {
      return ServerFailure(error.message);
    }

    if (error is CacheException) {
      return CacheFailure(error.message);
    }

    if (error is AppException) {
      return UnknownFailure(error.message);
    }

    return const UnknownFailure(ErrorMessages.unexpected);
  }

  static AuthFailure _handleAuthError(FirebaseAuthException error,) {
    switch (error.code) {
      case 'invalid-email':
      case 'missing-email':
        return const AuthFailure(ErrorMessages.invalidEmail);

      case 'invalid-credential':
      case 'invalid-login-credentials':
      case 'wrong-password':
      case 'user-not-found':
        return const AuthFailure(ErrorMessages.invalidCredentials);

      case 'email-already-in-use':
        return const AuthFailure(ErrorMessages.emailAlreadyInUse);

      case 'weak-password':
      case 'password-does-not-meet-requirements':
        return const AuthFailure(ErrorMessages.weakPassword);

      case 'user-disabled':
        return const AuthFailure(ErrorMessages.userDisabled);

      case 'too-many-requests':
        return const AuthFailure(ErrorMessages.tooManyRequests);

      case 'operation-not-allowed':
        return const AuthFailure(ErrorMessages.operationNotAllowed);

      case 'requires-recent-login':
        return const AuthFailure(ErrorMessages.requiresRecentLogin);

      case 'network-request-failed':
        return const AuthFailure(ErrorMessages.network);

      default:
        return const AuthFailure(ErrorMessages.unexpected);
    }
  }

  static Failure _handleFirebaseError(FirebaseException error,) {
    switch (error.code) {
      case 'permission-denied':
      case 'unauthenticated':
        return const DatabaseFailure(ErrorMessages.permissionDenied);

      case 'not-found':
        return const DatabaseFailure(ErrorMessages.documentNotFound);

      case 'unavailable':
      case 'deadline-exceeded':
        return const DatabaseFailure(ErrorMessages.databaseUnavailable);

      case 'already-exists':
        return const DatabaseFailure(ErrorMessages.dataAlreadyExists);

      case 'invalid-argument':
      case 'failed-precondition':
        return const DatabaseFailure(ErrorMessages.invalidData);

      default:
        return const DatabaseFailure(ErrorMessages.server);
    }
  }
}
