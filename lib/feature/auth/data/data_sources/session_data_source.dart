import 'package:academia_app/core/model/user_model.dart';

abstract class SessionDataSource {
  Future<void> signOut();

  Future<UserModel?> getCurrentUser();

  Stream<UserModel?> authStateChanges();
}
