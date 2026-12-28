import 'package:academia_app/core/model/user_model.dart';
import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthClientImpl implements AuthClient {
  final FirebaseAuth _firebaseAuth;

  AuthClientImpl(this._firebaseAuth);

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

    return UserModel.fromFireBase(updatedUser);
  }
}
