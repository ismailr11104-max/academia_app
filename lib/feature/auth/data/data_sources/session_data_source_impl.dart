import 'package:academia_app/core/model/user_model.dart';
import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:academia_app/feature/auth/data/data_sources/session_data_source.dart';

class SessionDataSourceImpl implements SessionDataSource {
  final AuthClient _authClient;

  SessionDataSourceImpl(this._authClient);

  @override
  Future<void> signOut() async {
    await _authClient.signOut();
  }

  @override
  UserModel? getCurrentUser() {
    return _authClient.currentUser;
  }

  @override
  Stream<UserModel?> authStateChanges() {
    return _authClient.authStateChanges();
  }
}
