import 'package:academia_app/core/enums/social_provider.dart';
import 'package:academia_app/core/model/user_model.dart';
import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:academia_app/core/services/network/firestore_database_client.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthClientImpl implements AuthClient {
  final FirebaseAuth _firebaseAuth;
  final FirestoreDatabaseClient _databaseClient;

  AuthClientImpl(this._firebaseAuth, this._databaseClient);

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'User not found.',
      );
    }

    await _databaseClient.saveUserToFirestore(user);
    return UserModel.fromFireBase(user);
  }

  @override
  Future<UserModel> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'User account could not be created.',
      );
    }

    await user.updateDisplayName(fullName);
    await user.reload();

    final updatedUser = _firebaseAuth.currentUser;

    if (updatedUser == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'User account could not be retrieved.',
      );
    }

    await _databaseClient.saveUserToFirestore(updatedUser, fullName: fullName);
    return UserModel.fromFireBase(updatedUser);
  }

  @override
  Future<UserModel> signInWithIdToken(
    SocialProvider provider,
    String idToken,
  ) async {
    final AuthCredential credential;

    switch (provider) {
      case SocialProvider.google:
        credential = GoogleAuthProvider.credential(idToken: idToken);

      case SocialProvider.facebook:
        throw FirebaseAuthException(
          code: 'unsupported-token',
          message: 'Facebook does not support ID token sign-in.',
        );
    }

    final result = await _firebaseAuth.signInWithCredential(credential);
    final user = result.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'social-sign-in-failed',
        message: 'Failed to sign in with ${provider.name}.',
      );
    }

    await _databaseClient.saveUserToFirestore(user);
    return UserModel.fromFireBase(user);
  }

  @override
  Future<UserModel> signInWithAccessToken(
    SocialProvider provider,
    String accessToken,
  ) async {
    final AuthCredential credential;

    switch (provider) {
      case SocialProvider.google:
        throw FirebaseAuthException(
          code: 'unsupported-token',
          message: 'Google requires an ID token.',
        );

      case SocialProvider.facebook:
        credential = FacebookAuthProvider.credential(accessToken);
    }

    final result = await _firebaseAuth.signInWithCredential(credential);
    final user = result.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'social-sign-in-failed',
        message: 'Failed to sign in with ${provider.name}.',
      );
    }

    await _databaseClient.saveUserToFirestore(user);
    return UserModel.fromFireBase(user);
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  @override
  UserModel? get currentUser {
    final user = _firebaseAuth.currentUser;

    if (user == null) return null;

    return UserModel.fromFireBase(user);
  }

  @override
  Stream<UserModel?> authStateChanges() {
    return _firebaseAuth.authStateChanges().map((user) {
      if (user == null) return null;

      return UserModel.fromFireBase(user);
    });
  }
}
