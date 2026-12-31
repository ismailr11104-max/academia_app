import 'package:academia_app/core/constants/storage_keys.dart';
import 'package:academia_app/core/services/local_storage_service/shared_preferences.dart';
import 'package:academia_app/core/utils/app_snackbar.dart';
import 'package:academia_app/core/utils/image_app.dart';
import 'package:academia_app/feature/auth/presentation/bloc/social_auth/social_auth_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/social_auth/social_auth_event.dart';
import 'package:academia_app/feature/auth/presentation/bloc/social_auth/social_auth_state.dart';
import 'package:academia_app/feature/auth/presentation/sign_up_view.dart';
import 'package:academia_app/feature/bottom_nav_bar/presentation/main_navigation_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

          // Social Authentication
          BlocConsumer<SocialAuthBloc, SocialAuthState>(
            listener: (context, state) async {
              if (state is SocialAuthSuccess) {
                await PrefsManager().setBool(StorageKeys.isLoggedIn, true);

                if (!context.mounted) return;

                AppSnackBar.showSuccess(
                  context,
                  message:
                      'تم تسجيل الدخول بنجاح، أهلاً بك في منصتك التعليمية!',
                );

                Navigator.of(context).pushNamedAndRemoveUntil(
                  MainNavigationView.mainNavigationRoute,
                  (route) => false,
                );
              }

              if (state is SocialAuthFailure) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              final bool isLoading = state is SocialAuthLoading;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SocialAuthButton(
                    text: isLoading
                        ? 'جارٍ تسجيل الدخول...'
                        : 'المتابعة باستخدام Google',
                    icon: SvgPicture.asset(
                      ImageApp.googleIcon,
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                    ),
                    onPressed: isLoading
                        ? null
                        : () {
                            context.read<SocialAuthBloc>().add(
                              const GoogleSignInRequested(),
                            );
                          },
                  ),

                  const SizedBox(height: 14),
                  SocialAuthButton(
                    text: isLoading
                        ? 'جارٍ تسجيل الدخول...'
                        : 'المتابعة باستخدام Facebook',
                    icon: SvgPicture.asset(
                      ImageApp.facebookIcon,
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                    ),
                    onPressed: isLoading
                        ? null
                        : () {
                            context.read<SocialAuthBloc>().add(
                              const FacebookSignInRequested(),
                            );
                          },
                  ),
                ],
              );
            },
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
