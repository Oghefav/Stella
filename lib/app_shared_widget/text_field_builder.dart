import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class TextFieldBuilder extends StatelessWidget {
  final TextEditingController controller;
  final bool? obscureText;
  final String hintText;
  final String? title;
 final String? Function(String?)? validator;
  final Widget? suffixIcon;
  const TextFieldBuilder({
    super.key,
    this.validator,
        required this.controller,
    required this.hintText,
    this.title,
    this.suffixIcon,
    this.obscureText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(title!, style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 3.h),
        ],
        TextFormField(
          validator: validator,
          controller: controller,
          obscureText: obscureText ?? false,
          decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            suffixIcon: suffixIcon,
            hintText: hintText,
          ),
        ),
      ],
    );
  }
}
