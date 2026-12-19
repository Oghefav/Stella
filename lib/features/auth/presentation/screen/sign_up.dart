import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:settla/app_shared_widget/app_button.dart';
import 'package:settla/app_shared_widget/text_field_builder.dart';
import 'package:settla/config/theme/colors.dart';
import 'package:settla/config/theme/theme_extension.dart';

class SignUpScreen extends HookWidget {
  SignUpScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    final isPasswordObsure = useState<bool>(true);
    final isConfirmPasswordObsure = useState<bool>(true);

    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();

    String? validateConfirmPasswordField(String? confirmPassword) {
      if ((confirmPassword != null && confirmPassword.isNotEmpty) &&
          (confirmPassword.trim() != passwordController.text.trim())) {
        return 'Passwords do not match';
      }
      return null;
    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Create your Settla account', style: textTheme.displayLarge),
              SizedBox(height: 2.h),
              Text('Get started in seconds', style: textTheme.bodyMedium),
              SizedBox(height: 10.h),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFieldBuilder(
                      validator: validateEmailField,
                      controller: emailController,
                      hintText: 'name@example.com',
                      title: 'Email',
                    ),
                    SizedBox(height: 12.h),
                    TextFieldBuilder(
                      validator: validatePassword,
                      controller: passwordController,
                      hintText: 'Minimum of 8 characters',
                      title: 'Password',
                      suffixIcon: GestureDetector(
                        onTap: () =>
                            isPasswordObsure.value = !isPasswordObsure.value,
                        child: Icon(
                          isPasswordObsure.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: theme.colorScheme.outline,
                          size: 20.sp,
                        ),
                      ),
                      obscureText: isPasswordObsure.value,
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      spacing: 2.w,
                      children: [
                        Text('Confirm password', style: textTheme.titleMedium),
                        Text(
                          '(Optional)',
                          style: TextStyle(color: Theme.of(context).extension<AppThemeExtension>()!.muted),
                        ),
                      ],
                    ),
                    TextFieldBuilder(
                      validator: validateConfirmPasswordField,
                      suffixIcon: GestureDetector(
                        onTap: () => isConfirmPasswordObsure.value =
                            !isConfirmPasswordObsure.value,
                        child: Icon(
                          isConfirmPasswordObsure.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: theme.colorScheme.outline,
                          size: 20.sp,
                        ),
                      ),
                      controller: confirmPasswordController,
                      obscureText: isConfirmPasswordObsure.value,
                      hintText: 'Re-enter password',
                    ),
                    SizedBox(height: 20.h),
                    AppButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          print('Form is valid');
                        }
                      },
                      child: Text(
                        'Create account',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 15.h),
                    RichText(
                      text: TextSpan(
                        text: 'Already have an account? ',
                        style: textTheme.bodyMedium,
                        children: [
                          TextSpan(
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                context.goNamed('login');
                              },
                            text: 'Log in',
                            style: textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w500,

                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? validateEmailField(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required';
    }
    if (!EmailValidator.validate(email)) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }
    if (password.length < 8) {
      return 'Password must contian mininum of 8 charaters';
    }

    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Include at least one uppercase letter';
    }

    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Include at least on lowercase letter';
    }

    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Include at least one digit';
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=/\\[\]~;]').hasMatch(password)) {
      return 'Include at least on special charater';
    }

    return null;
  }
}
