import 'package:academia_app/core/di/injection_container.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:academia_app/feature/auth/presentation/widgets/auth_background.dart';
import 'package:academia_app/feature/auth/presentation/widgets/sign_in_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  static const String signInRoute = 'signIn';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SignInBloc>(),
      child: const Scaffold(body: AuthBackground(child: SignInBody())),
    );
  }
}
