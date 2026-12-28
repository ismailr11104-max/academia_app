import 'package:equatable/equatable.dart';

class UserEntities extends Equatable {
  final String uid;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? photoUrl;
  final bool? isEmailVerified;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserEntities({
    required this.uid,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.photoUrl,
    required this.createdAt,
    required this.updatedAt,
    this.isEmailVerified,
  });

  @override
  List<Object?> get props => [
    uid,
    fullName,
    email,
    phoneNumber,
    photoUrl,
    isEmailVerified,
    createdAt,
    updatedAt,
  ];
}
