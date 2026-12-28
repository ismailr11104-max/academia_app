import 'package:academia_app/core/model/user_model.dart';

abstract class SocialAuthDataSource {
  Future<UserModel> signInWithGoogle();

  Future<UserModel> signInWithFacebook();
}
