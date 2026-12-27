import 'package:academia_app/feature/auth/presentation/widgets/auth_background.dart';
import 'package:academia_app/feature/auth/presentation/widgets/sign_in_body.dart';
import 'package:flutter/material.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  static const String signInRoute = 'signIn';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: AuthBackground(child: SignInBody()));
  }
}
