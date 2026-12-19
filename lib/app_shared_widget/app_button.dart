import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:settla/config/theme/colors.dart';

class AppButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget? child;

  final Color? color;
  const AppButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.color,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
        onPressed: widget.onPressed,
        
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          minimumSize: Size(double.infinity, 15.h),
          backgroundColor: Theme.of(context).colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(5.r),
          ),
        ),
        child: widget.child,
      );
  }
}
