import 'package:academia_app/core/enums/social_provider.dart';
import 'package:academia_app/core/model/user_model.dart';

abstract class AuthClient {
  Future<UserModel> signIn({required String email, required String password});

  Future<UserModel> signUp({
    required String fullName,
    required String email,
    required String password,
  });
  Future<UserModel> signInWithIdToken(SocialProvider provider, String idToken);

  Future<UserModel> signInWithAccessToken(
    SocialProvider provider,
    String accessToken,
  );

  Future<void> signOut();

  UserModel? get currentUser;

  Stream<UserModel?> authStateChanges();
}
