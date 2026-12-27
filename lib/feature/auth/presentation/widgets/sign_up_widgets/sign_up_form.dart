import 'package:academia_app/core/utils/app_validator.dart';
import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/image_app.dart';
import 'package:academia_app/core/widgets/custom_button.dart';
import 'package:academia_app/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'terms_and_conditions_checkbox.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordHidden = true;
  bool _isConfirmPasswordHidden = true;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate() && _agreedToTerms) {
      // هنا يتم استدعاء الـ Bloc لإنشاء الحساب
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomTextField(
            label: 'الاسم الكامل',
            hintText: 'اسمك الكامل',
            controller: _nameController,
            prefixIcon: const Icon(
              Icons.person_outline_rounded,
              color: ColorsApp.textSecondary,
              size: 20,
            ),
            validator: AppValidator.fullName,
          ),
          const SizedBox(height: 16),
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
          const SizedBox(height: 16),
          CustomTextField(
            label: 'كلمة المرور',
            hintText: 'أنشئ كلمة مرور',
            controller: _passwordController,
            prefixIcon: SvgPicture.asset(
              ImageApp.lockIcon,
              fit: BoxFit.contain,
            ),
            obscureText: _isPasswordHidden,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() => _isPasswordHidden = !_isPasswordHidden);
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
          const SizedBox(height: 16),
          CustomTextField(
            label: 'تأكيد كلمة المرور',
            hintText: 'أعد إدخال كلمة المرور',
            controller: _confirmPasswordController,
            prefixIcon: SvgPicture.asset(
              ImageApp.lockIcon,
              fit: BoxFit.contain,
            ),
            obscureText: _isConfirmPasswordHidden,
            suffixIcon: IconButton(
              onPressed: () {
                setState(
                  () => _isConfirmPasswordHidden = !_isConfirmPasswordHidden,
                );
              },
              icon: Icon(
                _isConfirmPasswordHidden
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: ColorsApp.textSecondary,
                size: 20,
              ),
            ),
            validator: (value) =>
                AppValidator.confirmPassword(value, _passwordController.text),
          ),
          const SizedBox(height: 14),
          TermsAndConditionsCheckbox(
            value: _agreedToTerms,
            onChanged: (value) {
              setState(() => _agreedToTerms = value ?? false);
            },
            onTermsTap: () {
              // فتح صفحة الشروط والأحكام
            },
          ),
          const SizedBox(height: 20),
          CustomButton(text: 'إنشاء الحساب', onPressed: _onSubmit),
        ],
      ),
    );
  }
}
