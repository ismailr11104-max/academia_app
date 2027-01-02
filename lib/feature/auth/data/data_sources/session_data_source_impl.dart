import 'package:academia_app/core/constants/collection_names.dart';
import 'package:academia_app/core/model/user_model.dart';
import 'package:academia_app/core/services/network/auth_client.dart';
import 'package:academia_app/core/services/network/firestore_database_client.dart';
import 'package:academia_app/feature/auth/data/data_sources/session_data_source.dart';

class SessionDataSourceImpl implements SessionDataSource {
  final AuthClient _authClient;
  final FirestoreDatabaseClient _databaseClient;

  SessionDataSourceImpl(this._authClient, this._databaseClient);

  @override
  Future<void> signOut() async {
    await _authClient.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final authUser = _authClient.currentUser;

    if (authUser == null) return null;

    final users = await _databaseClient.getDocuments(
      collection: CollectionNames.users,
      whereField: 'uid',
      isEqualTo: authUser.uid,
    );

    if (users.isEmpty) return null;

    return UserModel.fromJson(users.first);
  }

  @override
  Stream<UserModel?> authStateChanges() {
    return _authClient.authStateChanges().asyncMap((authUser) async {
      if (authUser == null) return null;

      final users = await _databaseClient.getDocuments(
        collection: CollectionNames.users,
        whereField: 'uid',
        isEqualTo: authUser.uid,
      );

      if (users.isEmpty) return null;

      return UserModel.fromJson(users.first);
    });
  }
}
