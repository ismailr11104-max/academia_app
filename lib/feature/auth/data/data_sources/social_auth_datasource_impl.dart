import 'package:academia_app/core/enums/social_provider.dart';
import 'package:academia_app/core/model/user_model.dart';
import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:academia_app/feature/auth/data/data_sources/social_auth_datasource.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SocialAuthDataSourceImpl implements SocialAuthDataSource {
  final AuthClient _authClient;

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Future<void>? _initialization;

  SocialAuthDataSourceImpl(this._authClient);

  Future<void> _ensureInitialized() {
    if (_serverClientId.isEmpty) {
      throw StateError('Google Web Client ID is missing.');
    }

    return _initialization ??= _googleSignIn.initialize(
      serverClientId: _serverClientId,
    );
  }

  static const String _serverClientId =
      '567638375695-6dhm4nn8a5cn1gh18nnp1bsugg1kv5su.apps.googleusercontent.com';

  @override
  Future<UserModel> signInWithGoogle() async {
    await _ensureInitialized();

    final googleUser = await _googleSignIn.authenticate();

    final idToken = googleUser.authentication.idToken;

    if (idToken == null) {
      throw Exception('Failed to retrieve Google ID token.');
    }

    return _authClient.signInWithIdToken(SocialProvider.google, idToken);
  }

  @override
  Future<UserModel> signInWithFacebook() async {
    final LoginResult result = await FacebookAuth.instance.login();

    if (result.status == LoginStatus.cancelled) {
      throw Exception('Facebook sign-in was cancelled.');
    }

    if (result.status != LoginStatus.success || result.accessToken == null) {
      throw Exception(result.message ?? 'Facebook sign-in failed.');
    }

    final String accessToken = result.accessToken!.tokenString;

    return _authClient.signInWithAccessToken(
      SocialProvider.facebook,
      accessToken,
    );
  }
}
