import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/utils/theme/app_colors.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = _build(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.lightSurface,
    surface: AppColors.lightSurface,
    surfaceSoft: AppColors.lightSurfaceSoft,
    border: AppColors.lightBorder,
    textPrimary: AppColors.lightTextPrimary,
    textSecondary: AppColors.lightTextSecondary,
    textMuted: AppColors.lightTextMuted,
    error: AppColors.error,
  );

  static final ThemeData darkTheme = _build(
    brightness: Brightness.dark,
    primary: AppColors.primaryDark,
    onPrimary: AppColors.darkSurface,
    surface: AppColors.darkSurface,
    surfaceSoft: AppColors.darkSurfaceSoft,
    border: AppColors.darkBorder,
    textPrimary: AppColors.darkTextPrimary,
    textSecondary: AppColors.darkTextSecondary,
    textMuted: AppColors.darkTextMuted,
    error: AppColors.errorDark,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color primary,
    required Color onPrimary,
    required Color surface,
    required Color surfaceSoft,
    required Color border,
    required Color textPrimary,
    required Color textSecondary,
    required Color textMuted,
    required Color error,
  }) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: primary,
        onPrimary: onPrimary,
        secondary: surfaceSoft,
        onSecondary: textPrimary,
        error: error,
        onError: Colors.white,
        surface: surface,
        onSurface: textPrimary,
        onSurfaceVariant: textSecondary,
        outline: border,
        outlineVariant: border,
        surfaceContainerHighest: surfaceSoft,
      ),
      scaffoldBackgroundColor: surface,
      splashFactory: NoSplash.splashFactory,
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: textPrimary),
        bodyMedium: TextStyle(color: textSecondary),
        bodySmall: TextStyle(color: textMuted),
        titleLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          letterSpacing: -1,
          color: textPrimary,
        ),
        labelLarge: TextStyle(fontWeight: FontWeight.w600, color: textPrimary),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        foregroundColor: textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardColor: surfaceSoft,
      cardTheme: CardThemeData(
        color: surfaceSoft,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: DividerThemeData(color: border, space: 1, thickness: 1),
      inputDecorationTheme: _inputDecorationTheme(
        fillColor: surfaceSoft,
        borderColor: Colors.transparent,
        focusColor: textMuted,
        hintColor: textMuted,
        errorColor: error,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          elevation: 0,
          shape: shape,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          side: BorderSide(color: border),
          shape: shape,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: textPrimary),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? onPrimary : textMuted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? primary : surfaceSoft,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? primary : border,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: surfaceSoft,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: textPrimary,
        contentTextStyle: TextStyle(color: surface),
        behavior: SnackBarBehavior.floating,
        shape: shape,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: surface,
        headerBackgroundColor: primary,
        headerForegroundColor: onPrimary,
        dayForegroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return onPrimary;
          return textPrimary;
        }),
        dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primary;
          return null;
        }),
        todayForegroundColor: WidgetStatePropertyAll(textPrimary),
        todayBorder: BorderSide(color: textPrimary),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: surface,
        dialHandColor: primary,
        hourMinuteTextColor: textPrimary,
        dayPeriodTextColor: textPrimary,
      ),
      extensions: [
        AppCustomColors(
          successSoft: surfaceSoft,
          onSuccessSoft: textPrimary,
          surfaceSoft: surfaceSoft,
          textMuted: textMuted,
        ),
      ],
    );
  }

  static InputDecorationTheme _inputDecorationTheme({
    required Color fillColor,
    required Color borderColor,
    required Color focusColor,
    required Color hintColor,
    required Color errorColor,
  }) {
    OutlineInputBorder border([Color? color, double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: color ?? borderColor, width: width),
      );
    }

    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      hintStyle: TextStyle(color: hintColor),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      border: border(),
      enabledBorder: border(),
      focusedBorder: border(focusColor, 1),
      errorBorder: border(errorColor),
      focusedErrorBorder: border(errorColor, 2),
    );
  }
}

class AppCustomColors extends ThemeExtension<AppCustomColors> {
  final Color? successSoft;
  final Color? onSuccessSoft;
  final Color? surfaceSoft;
  final Color? textMuted;

  const AppCustomColors({
    required this.successSoft,
    required this.onSuccessSoft,
    required this.surfaceSoft,
    required this.textMuted,
  });

  static AppCustomColors of(BuildContext context) {
    return Theme.of(context).extension<AppCustomColors>()!;
  }

  @override
  AppCustomColors copyWith({
    Color? successSoft,
    Color? onSuccessSoft,
    Color? surfaceSoft,
    Color? textMuted,
  }) {
    return AppCustomColors(
      successSoft: successSoft ?? this.successSoft,
      onSuccessSoft: onSuccessSoft ?? this.onSuccessSoft,
      surfaceSoft: surfaceSoft ?? this.surfaceSoft,
      textMuted: textMuted ?? this.textMuted,
    );
  }

  @override
  AppCustomColors lerp(ThemeExtension<AppCustomColors>? other, double t) {
    if (other is! AppCustomColors) {
      return this;
    }
    return AppCustomColors(
      successSoft: Color.lerp(successSoft, other.successSoft, t),
      onSuccessSoft: Color.lerp(onSuccessSoft, other.onSuccessSoft, t),
      surfaceSoft: Color.lerp(surfaceSoft, other.surfaceSoft, t),
      textMuted: Color.lerp(textMuted, other.textMuted, t),
    );
  }
}
