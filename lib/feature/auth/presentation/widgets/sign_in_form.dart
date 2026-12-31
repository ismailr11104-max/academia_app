import 'package:academia_app/core/constants/storage_keys.dart';
import 'package:academia_app/core/services/local_storage_service/shared_preferences.dart';
import 'package:academia_app/core/utils/app_snackbar.dart';
import 'package:academia_app/core/utils/app_validator.dart';
import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/image_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:academia_app/core/widgets/custom_button.dart';
import 'package:academia_app/core/widgets/custom_text_field.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_in/sign_in_event.dart';
import 'package:academia_app/feature/auth/presentation/bloc/sign_in/sign_in_state.dart';
import 'package:academia_app/feature/bottom_nav_bar/presentation/main_navigation_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordHidden = true;
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<SignInBloc>().add(
      SignInRequested(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomTextField(
            label: 'البريد الإلكتروني',
            hintText: 'you@example.com',
            controller: _emailController,
            prefixIcon: SvgPicture.asset(
              ImageApp.emailIcon,
              fit: BoxFit.contain,
            ),
            keyboardType: TextInputType.emailAddress,
            validator: AppValidator.email,
          ),
          const SizedBox(height: 18),
          CustomTextField(
            label: 'كلمة المرور',
            hintText: 'أدخل كلمة المرور',
            controller: _passwordController,
            prefixIcon: SvgPicture.asset(
              ImageApp.lockIcon,
              fit: BoxFit.contain,
            ),
            obscureText: _isPasswordHidden,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _isPasswordHidden = !_isPasswordHidden;
                });
              },
              icon: Icon(
                _isPasswordHidden
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: ColorsApp.textSecondary,
                size: 20,
              ),
            ),
            validator: AppValidator.password,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: _rememberMe,
                      activeColor: ColorsApp.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _rememberMe = value ?? false;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'تذكّرني',
                    style: TextStyleApp.regular14.copyWith(
                      color: ColorsApp.textSecondary,
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'نسيت كلمة المرور؟',
                  style: TextStyleApp.medium14.copyWith(
                    color: ColorsApp.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          BlocConsumer<SignInBloc, SignInState>(
            listener: (context, state) {
              if (state is SignInFailure) {
                AppSnackBar.showError(context, message: state.message);
              }

              if (state is SignInSuccess) {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  MainNavigationView.mainNavigationRoute,
                  (route) => false,
                );
                PrefsManager().setBool(StorageKeys.isLoggedIn, true);
                AppSnackBar.showSuccess(
                  context,
                  message:
                      'تم تسجيل الدخول بنجاح، أهلاً بك في منصتك التعليمية!',
                );
              }
            },
            builder: (context, state) {
              final isLoading = state is SignInLoading;

              return CustomButton(
                text: isLoading ? 'جارٍ تسجيل الدخول...' : 'تسجيل الدخول',
                onPressed: isLoading ? null : _onSubmit,
              );
            },
          ),
        ],
      ),
    );
  }
}
