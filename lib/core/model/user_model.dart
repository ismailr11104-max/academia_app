import 'package:academia_app/core/entities/user_entities.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserModel extends UserEntities {
  const UserModel({
    required super.uid,
    required super.fullName,
    required super.email,
    required super.createdAt,
    required super.updatedAt,
    required super.phoneNumber,
    required super.photoUrl,
    required super.isEmailVerified,
  });

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'isEmailVerified': isEmailVerified,
      'phoneNumber': phoneNumber,
      'photoUrl': photoUrl,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String?,
      photoUrl: json['photoUrl'] as String?,
      isEmailVerified: json['isEmailVerified'] as bool? ?? false,
      createdAt: (json['createdAt']).toDate(),
      updatedAt: (json['updatedAt']).toDate(),
    );
  }
  factory UserModel.fromFireBase(User user) {
    return UserModel(
      uid: user.uid,
      fullName: user.displayName ?? '',
      email: user.email ?? '',
      isEmailVerified: user.emailVerified,
      phoneNumber: user.phoneNumber,
      photoUrl: user.photoURL,
      createdAt: user.metadata.creationTime ?? DateTime.now(),
      updatedAt: user.metadata.creationTime ?? DateTime.now(),
    );
  }
}
