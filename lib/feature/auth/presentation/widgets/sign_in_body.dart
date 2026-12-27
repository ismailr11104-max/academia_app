import 'package:academia_app/core/utils/image_app.dart';
import 'package:academia_app/feature/auth/presentation/sign_up_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'auth_header.dart';
import 'auth_switch_prompt.dart';
import 'or_divider.dart';
import 'sign_in_form.dart';
import 'social_auth_button.dart';

class SignInBody extends StatelessWidget {
  const SignInBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 48),
          const AuthHeader(
            title: 'مرحباً بعودتك!',
            subtitle: 'واصل رحلتك التعليمية مع Academia.',
          ),
          const SizedBox(height: 36),
          const SignInForm(),
          const SizedBox(height: 24),
          const OrDivider(),
          const SizedBox(height: 24),
          SocialAuthButton(
            text: 'المتابعة باستخدام Google',
            icon: SvgPicture.asset(
              ImageApp.googleIcon,
              width: 20,
              height: 20,
              fit: BoxFit.contain,
            ),
            onPressed: () {},
          ),
          const SizedBox(height: 14),
          SocialAuthButton(
            text: 'المتابعة باستخدام Facebook',
            icon: SvgPicture.asset(
              ImageApp.facebookIcon,
              width: 20,
              height: 20,
              fit: BoxFit.contain,
            ),
            onPressed: () {},
          ),
          const SizedBox(height: 32),
          AuthSwitchPrompt(
            questionText: 'ليس لديك حساب؟',
            actionText: 'إنشاء حساب',
            onTap: () {
              Navigator.of(context).pushNamed(SignUpView.signUpRoute);
            },
          ),
        ],
      ),
    );
  }
}
