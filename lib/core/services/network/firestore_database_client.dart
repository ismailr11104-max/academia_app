import 'package:firebase_auth/firebase_auth.dart';

abstract class FirestoreDatabaseClient {
  Future<void> saveUserToFirestore(User user, {String? fullName});
  Future<List<Map<String, dynamic>>> getDocuments({
    required String collection,
    String? whereField,
    Object? isEqualTo,
    String? orderBy,
    bool descending = false,
  });
}
