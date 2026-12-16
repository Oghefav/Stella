import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:settla/app_shared_widget/app_button.dart';
import 'package:settla/app_shared_widget/text_field_builder.dart';
import 'package:settla/config/colors.dart';

class LoginScreen extends HookWidget {
  LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final isPasswordObsure = useState<bool>(true);

    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();

    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Log into your Settla account',
                style: textTheme.displayLarge,
              ),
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
                          color: AppColors.thickerGrey,
                          size: 20.sp,
                        ),
                      ),
                      obscureText: isPasswordObsure.value,
                    ),
                    SizedBox(height: 20.h),
                    AppButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          print('form is valid');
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
                                context.goNamed('signup');
                              },
                            text: 'Sign up',
                            style: textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w500,

                              color: AppColors.primaryColor,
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

    return null;
  }
}
