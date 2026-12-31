import 'package:firebase_auth/firebase_auth.dart';

abstract class FirestoreDatabaseClient {
  Future<void> saveUserToFirestore(User user, {String? fullName});
}
