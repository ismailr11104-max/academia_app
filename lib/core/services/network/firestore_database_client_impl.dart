import 'package:academia_app/core/services/network/firestore_database_client.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreDatabaseClientImpl implements FirestoreDatabaseClient {
  final FirebaseFirestore _firestore;

  FirestoreDatabaseClientImpl(this._firestore);

  @override
  Future<void> saveUserToFirestore(User user, {String? fullName}) async {
    final userRef = _firestore.collection('users').doc(user.uid);
    final docSnapshot = await userRef.get();

    if (!docSnapshot.exists) {
      await userRef.set({
        'uid': user.uid,
        'email': user.email,
        'fullName': fullName ?? user.displayName ?? '',
        'phoneNumber': user.phoneNumber,
        'photoUrl': user.photoURL,
        'role': 'student',
        'isActive': true,
        'isEmailVerified': user.emailVerified,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
  }
}
