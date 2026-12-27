import 'package:academia_app/core/utils/image_app.dart';
import 'package:academia_app/feature/auth/presentation/widgets/auth_header.dart';
import 'package:academia_app/feature/auth/presentation/widgets/auth_switch_prompt.dart';
import 'package:academia_app/feature/auth/presentation/widgets/or_divider.dart';
import 'package:academia_app/feature/auth/presentation/widgets/social_auth_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'sign_up_form.dart';

class SignUpBody extends StatelessWidget {
  const SignUpBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          const AuthHeader(
            title: 'أنشئ حسابك',
            subtitle: 'انضم إلى Academia وابدأ رحلتك التعليمية اليوم.',
          ),
          const SizedBox(height: 28),
          const SignUpForm(),
          const SizedBox(height: 20),
          const OrDivider(),
          const SizedBox(height: 20),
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
          const SizedBox(height: 24),
          AuthSwitchPrompt(
            questionText: 'لديك حساب بالفعل؟',
            actionText: 'تسجيل الدخول',
            onTap: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
