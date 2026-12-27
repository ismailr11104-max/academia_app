import 'package:academia_app/feature/auth/presentation/widgets/auth_background.dart';
import 'package:flutter/material.dart';

import 'widgets/sign_up_widgets/sign_up_body.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  static const String signUpRoute = 'signUp';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: AuthBackground(child: SignUpBody()));
  }
}
