import 'package:academia_app/core/model/user_model.dart';
import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:academia_app/feature/auth/data/data_sources/email_auth_datasource.dart';

class EmailAuthDataSourceImpl implements EmailAuthDataSource {
  final AuthClient _authClient;

  EmailAuthDataSourceImpl(this._authClient);

  @override
  Future<UserModel> signIn({required String email, required String password}) {
    return _authClient.signIn(email: email, password: password);
  }

  @override
  Future<UserModel> signUp({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _authClient.signUp(
      fullName: fullName,
      email: email,
      password: password,
    );
  }
}
