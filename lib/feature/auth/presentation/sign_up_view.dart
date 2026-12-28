import 'package:academia_app/core/di/injection_container.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_up/sign_up_bloc.dart';
import 'package:academia_app/feature/auth/presentation/widgets/auth_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/sign_up_widgets/sign_up_body.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  static const String signUpRoute = 'signUp';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignUpBloc>(),
      child: Scaffold(body: AuthBackground(child: SignUpBody())),
    );
  }
}
