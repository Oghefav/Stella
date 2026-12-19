import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:settla/config/theme/colors.dart';
import 'package:settla/config/theme/theme_extension.dart';

class AppTheme {
  static const _lightExtenstion = AppThemeExtension(
    backgroundSecondary: AppColors.neutral100,
    surfaceSecondary: AppColors.neutral50,
    surfaceTertiary: AppColors.neutral100,
    surfaceHover: AppColors.neutral100,
    foregroundSecondary: AppColors.neutral600,
    muted: AppColors.neutral500,
    placeholder: AppColors.neutral400,
    disabled: AppColors.neutral400,
    inverse: AppColors.neutral0,
    primaryHover: AppColors.teal700,
    primaryActive: AppColors.teal800,
    primarySubtle: AppColors.teal50,
    primarySubtleBorder: AppColors.teal200,
    success: AppColors.green600,
    warning: Color(0xFFD97706),
    info: Color(0xFF2563EB),
    badgeSuccessBg: AppColors.green100,
    badgeSuccessText: AppColors.green800,
    badgeWarningBg: Color(0xFFFEF3C7),
    badgeWarningText: Color(0XFF92400E),
    badgeDangerBg: Color(0XFFFEE2E2),
    badgeDangerText: Color(0xFF991B1B),
    badgeNeutralBg: AppColors.neutral100,
    badgeNeutralText: AppColors.neutral600,
    badgeAccentBg: AppColors.amber,
    badgeAccentText: AppColors.neutral900,
  );

  static const _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.teal700,
    onPrimary: AppColors.neutral0,
    primaryContainer: AppColors.teal50,
    secondary: AppColors.green600,
    onSecondary: AppColors.neutral0,
    error: Color(0xFFd97706),
    onError: AppColors.neutral0,
    surface: Color(0xFFffffff),
    onSurface: Color(0xFF0F172A),
    outline: AppColors.neutral300,
    outlineVariant: AppColors.neutral200,
  );

  static ThemeData get lightThemeData {
    return ThemeData(
      colorScheme: _lightColorScheme,
      extensions: [_lightExtenstion],
      scaffoldBackgroundColor: AppColors.neutral50,
      drawerTheme: DrawerThemeData(
        backgroundColor: AppColors.neutral50,
        endShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10.r)
        )
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          color: _lightExtenstion.placeholder,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(color: _lightColorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: _lightColorScheme.outline, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(color: _lightColorScheme.error),
        ),
      ),
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: 40.sp,
          fontWeight: FontWeight.w700,
          color: _lightColorScheme.onSurface,
        ),
        bodyMedium: TextStyle(
          fontSize: 13.sp,
          color: _lightExtenstion.foregroundSecondary,
        ),
        titleMedium: TextStyle(
          fontSize: 15.sp,
          color: _lightColorScheme.onSurface,
        ),
      ),
    );
  }

  static const _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.teal400,
    primaryContainer: Color(0xFF123B3A),
    onPrimary: AppColors.neutral900,
    secondary: AppColors.green400,
    onSecondary: AppColors.neutral900,
    error: Color(0xFFF87171),
    onError: AppColors.neutral900,
    surface: Color(0xFF111C2E),
    onSurface: AppColors.neutral50,
    outline: Color(0xFF334155),
    outlineVariant: Color(0xff263449),
  );

  static const _darkExtenstion = AppThemeExtension(
    backgroundSecondary: AppColors.neutral900,
    surfaceSecondary: Color(0xFF172438),
    surfaceTertiary: AppColors.neutral300,
    surfaceHover: Color(0xFF263449),
    foregroundSecondary: AppColors.neutral300,
    muted: AppColors.neutral400,
    placeholder: AppColors.neutral500,
    disabled: AppColors.neutral500,
    inverse: AppColors.neutral900,
    primaryHover: AppColors.teal300,
    primaryActive: AppColors.teal500,
    primarySubtle: Color(0xFF123B3A),
    primarySubtleBorder: AppColors.teal800,
    success: AppColors.green400,
    warning: Color(0xFFFBBF24),
    info: Color(0xFF60A5FA),
    badgeSuccessBg: AppColors.green900,
    badgeSuccessText: AppColors.green200,
    badgeWarningBg: Color(0xFF78350F),
    badgeWarningText: Color(0xFFFDE68A),
    badgeDangerBg: Color(0xFF7F1D1D),
    badgeDangerText: AppColors.neutral300,
    badgeNeutralBg: Color(0xFF263449),
    badgeNeutralText: Color(0xFFCBD5E1),
    badgeAccentBg: AppColors.amber,
    badgeAccentText: AppColors.neutral900,
  );

  static ThemeData get darkThemeData {
    return ThemeData(
      colorScheme: _darkColorScheme,
      extensions: [_darkExtenstion],
      scaffoldBackgroundColor: AppColors.darkbg,
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          color: _darkExtenstion.placeholder,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(color: _darkColorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(color: _darkColorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: _darkColorScheme.outline, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(color: _darkColorScheme.error),
        ),
      ),
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: 40.sp,
          fontWeight: FontWeight.w700,
          color: _darkColorScheme.onSurface,
        ),
        bodyMedium: TextStyle(
          fontSize: 13.sp,
          color: _darkExtenstion.foregroundSecondary,
        ),
        titleMedium: TextStyle(
          fontSize: 15.sp,
          color: _darkColorScheme.onSurface,
        ),
        titleLarge: TextStyle(
          fontSize: 15.sp,
          fontWeight: FontWeight.w900,
          color: _darkColorScheme.onSurface,
        ),
      ),
      
      drawerTheme: DrawerThemeData(
        backgroundColor: AppColors.darkbg,
        endShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10.r)
        )
      )
    );
  }
}
