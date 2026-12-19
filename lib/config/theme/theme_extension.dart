import 'package:flutter/material.dart';

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  // Backgrounds
  final Color backgroundSecondary;

  // Surfaces
  final Color surfaceSecondary;
  final Color surfaceTertiary;
  final Color surfaceHover;

  // Text and foreground
  final Color foregroundSecondary;
  final Color muted;
  final Color placeholder;
  final Color disabled;
  final Color inverse;

  // Borders and primary states
  final Color primaryHover;
  final Color primaryActive;
  final Color primarySubtle;
  final Color primarySubtleBorder;

  // Status colours
  final Color success;
  final Color warning;
  final Color info;

  // Success badge
  final Color badgeSuccessBg;
  final Color badgeSuccessText;

  // Warning badge
  final Color badgeWarningBg;
  final Color badgeWarningText;

  // Danger badge
  final Color badgeDangerBg;
  final Color badgeDangerText;

  // Neutral badge
  final Color badgeNeutralBg;
  final Color badgeNeutralText;

  // Accent badge
  final Color badgeAccentBg;
  final Color badgeAccentText;

  const AppThemeExtension({
    required this.backgroundSecondary,
    required this.surfaceSecondary,
    required this.surfaceTertiary,
    required this.surfaceHover,
    required this.foregroundSecondary,
    required this.muted,
    required this.placeholder,
    required this.disabled,
    required this.inverse,
    required this.primaryHover,
    required this.primaryActive,
    required this.primarySubtle,
    required this.primarySubtleBorder,
    required this.success,
    required this.warning,
    required this.info,
    required this.badgeSuccessBg,
    required this.badgeSuccessText,
    required this.badgeWarningBg,
    required this.badgeWarningText,
    required this.badgeDangerBg,
    required this.badgeDangerText,
    required this.badgeNeutralBg,
    required this.badgeNeutralText,
    required this.badgeAccentBg,
    required this.badgeAccentText,
  });

  @override
  AppThemeExtension copyWith() => this;

  @override
  AppThemeExtension lerp(covariant AppThemeExtension? other, double t) {
    if (other != null) {
      return this;
    }
    return AppThemeExtension(
      backgroundSecondary: Color.lerp(
        backgroundSecondary,
        other!.backgroundSecondary,
        t,
      )!,
      inverse: Color.lerp(inverse, other.inverse, t)!,
      primaryActive: Color.lerp(primaryActive, other.primaryActive, t)!,
      primaryHover: Color.lerp(primaryHover, other.primaryHover, t)!,
      badgeAccentBg: Color.lerp(badgeAccentBg, other.badgeAccentBg, t)!,
      badgeAccentText: Color.lerp(badgeAccentText, other.badgeAccentText, t)!,
      badgeSuccessBg: Color.lerp(badgeSuccessBg, other.badgeSuccessBg, t)!,
      badgeSuccessText: Color.lerp(
        badgeSuccessText,
        other.badgeSuccessText,
        t,
      )!,
      badgeWarningBg: Color.lerp(badgeWarningBg, other.badgeWarningBg, t)!,
      badgeDangerBg: Color.lerp(badgeDangerBg, other.badgeDangerBg, t)!,
      badgeWarningText: Color.lerp(
        badgeWarningText,
        other.badgeWarningText,
        t,
      )!,
      badgeDangerText: Color.lerp(badgeDangerText, other.badgeDangerText, t)!,
      badgeNeutralBg: Color.lerp(badgeNeutralBg, other.badgeNeutralBg, t)!,
      badgeNeutralText: Color.lerp(
        badgeNeutralText,
        other.badgeNeutralText,
        t,
      )!,

      surfaceSecondary: Color.lerp(
        surfaceSecondary,
        other.surfaceSecondary,
        t,
      )!,
      surfaceTertiary: Color.lerp(surfaceTertiary, other.surfaceTertiary, t)!,
      surfaceHover: Color.lerp(surfaceHover, other.surfaceHover, t)!,
      foregroundSecondary: Color.lerp(
        foregroundSecondary,
        other.foregroundSecondary,
        t,
      )!,
      muted: Color.lerp(muted, other.muted, t)!,
      placeholder: Color.lerp(placeholder, other.placeholder, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
      primarySubtle: Color.lerp(primarySubtle, other.primarySubtle, t)!,
      primarySubtleBorder: Color.lerp(
        primarySubtleBorder,
        other.primarySubtleBorder,
        t,
      )!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
    );
  }
}
