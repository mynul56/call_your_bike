import 'package:flutter/material.dart';
import 'app_colors.dart';

@immutable
class CustomThemeExtension extends ThemeExtension<CustomThemeExtension> {
  const CustomThemeExtension({
    required this.escrowLocked,
    required this.trustHigh,
    required this.trustMedium,
    required this.trustLow,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
  });

  final Color escrowLocked;
  final Color trustHigh;
  final Color trustMedium;
  final Color trustLow;
  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  @override
  CustomThemeExtension copyWith({
    Color? escrowLocked,
    Color? trustHigh,
    Color? trustMedium,
    Color? trustLow,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
  }) {
    return CustomThemeExtension(
      escrowLocked: escrowLocked ?? this.escrowLocked,
      trustHigh: trustHigh ?? this.trustHigh,
      trustMedium: trustMedium ?? this.trustMedium,
      trustLow: trustLow ?? this.trustLow,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
    );
  }

  @override
  CustomThemeExtension lerp(
    ThemeExtension<CustomThemeExtension>? other,
    double t,
  ) {
    if (other is! CustomThemeExtension) {
      return this;
    }
    return CustomThemeExtension(
      escrowLocked: Color.lerp(escrowLocked, other.escrowLocked, t)!,
      trustHigh: Color.lerp(trustHigh, other.trustHigh, t)!,
      trustMedium: Color.lerp(trustMedium, other.trustMedium, t)!,
      trustLow: Color.lerp(trustLow, other.trustLow, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
    );
  }
}

// Light Theme Extension
final lightCustomTheme = CustomThemeExtension(
  escrowLocked: AppColors.escrowLocked,
  trustHigh: AppColors.trustHigh,
  trustMedium: AppColors.trustMedium,
  trustLow: AppColors.trustLow,
  success: AppColors.success,
  warning: AppColors.warning,
  error: AppColors.error,
  info: AppColors.info,
);

// Dark Theme Extension (Adjusted for contrast if needed, currently same)
final darkCustomTheme = CustomThemeExtension(
  escrowLocked: Color(0xFFA56EFF), // Lighter purple for dark mode
  trustHigh: Color(0xFF42BE65),
  trustMedium: Color(0xFFF1C21B),
  trustLow: Color(0xFFFA4D56),
  success: Color(0xFF42BE65),
  warning: Color(0xFFF1C21B),
  error: Color(0xFFFA4D56),
  info: Color(0xFF4589FF),
);
