import 'package:academia_app/core/model/user_model.dart';

abstract class EmailAuthDataSource {
  Future<UserModel> signIn({
    required String email,
    required String password,
  });
}