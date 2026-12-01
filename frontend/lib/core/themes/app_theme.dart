import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_design_constants.dart';

import 'app_colors.dart';
import 'app_theme_extension.dart';

abstract final class AppTheme {
  static const _darkColors = RobnettLabColors(
    canvas: DarkColors.background,
    panel: DarkColors.panel,
    elevated: DarkColors.elevated,
    input: DarkColors.input,
    terminal: DarkColors.terminal,
    border: DarkColors.border,
    grid: DarkColors.canvasGrid,
    iconBackground: DarkColors.iconBackground,
    interfaceBackground: DarkColors.interfaceBackground,
    toolbarBorder: DarkColors.toolbarBorder,
    primary: DarkColors.primary,
    secondary: DarkColors.secondary,
    accent: DarkColors.accent,
    softAccent: DarkColors.softAccent,
    mutedAccent: DarkColors.mutedAccent,
    onPrimary: DarkColors.onPrimary,
    textPrimary: DarkColors.textPrimary,
    textBody: DarkColors.textBody,
    textSecondary: DarkColors.textSecondary,
    textMuted: DarkColors.textMuted,
    textLabel: DarkColors.textLabel,
    breadcrumbText: DarkColors.breadcrumbText,
    deviceLabel: DarkColors.deviceLabel,
    router: DarkColors.router,
    routerBackground: DarkColors.routerBackground,
    routerIcon: DarkColors.routerIcon,
    routerText: DarkColors.routerText,
    networkSwitch: DarkColors.networkSwitch,
    switchBackground: DarkColors.switchBackground,
    switchIcon: DarkColors.switchIcon,
    switchText: DarkColors.switchText,
    endDevice: DarkColors.endDevice,
    endDeviceBackground: DarkColors.endDeviceBackground,
    cable: DarkColors.cable,
    activePort: DarkColors.activePort,
    inactivePort: DarkColors.inactivePort,
    online: DarkColors.online,
    offline: DarkColors.offline,
    success: DarkColors.success,
    connectedText: DarkColors.connectedText,
    warning: DarkColors.warning,
    error: DarkColors.error,
  );

  static final ThemeData dark = _build(
    const ColorScheme.dark(
      primary: DarkColors.primary,
      onPrimary: DarkColors.onPrimary,
      primaryContainer: DarkColors.mutedAccent,
      onPrimaryContainer: DarkColors.softAccent,

      secondary: DarkColors.secondary,
      onSecondary: DarkColors.background,

      surface: DarkColors.panel,
      onSurface: DarkColors.textPrimary,
      onSurfaceVariant: DarkColors.textSecondary,

      surfaceContainerLowest: DarkColors.terminal,
      surfaceContainerLow: DarkColors.background,
      surfaceContainer: DarkColors.panel,
      surfaceContainerHigh: DarkColors.elevated,
      surfaceContainerHighest: DarkColors.input,

      outline: DarkColors.textMuted,
      outlineVariant: DarkColors.border,

      error: DarkColors.error,
      onError: DarkColors.background,
    ),
    _darkColors,
  );

  static ThemeData _build(ColorScheme scheme, RobnettLabColors colors) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,

      scaffoldBackgroundColor: colors.canvas,
      canvasColor: colors.canvas,
      cardColor: colors.elevated,
      dividerColor: colors.border,
      hintColor: colors.textMuted,

      extensions: [colors],
    );

    final inter = GoogleFonts.interTextTheme(base.textTheme)
        .apply(bodyColor: colors.textBody, displayColor: colors.textPrimary);

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(6),
    );

    OutlineInputBorder inputBorder(Color color) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: color),
      );
    }

    return base.copyWith(
      textTheme: inter,

      // App bar
      appBarTheme: AppBarThemeData(
        backgroundColor: colors.panel,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: AppDesignConstants.toolbarHeight,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: colors.textPrimary,
        ),
      ),

      // Icons
      iconTheme: IconThemeData(color: colors.textSecondary, size: 18),

      // Dividers
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: 1,
        space: 1,
      ),

      // Cards
      cardTheme: CardThemeData(
        color: colors.elevated,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: shape.copyWith(side: BorderSide(color: colors.border)),
      ),

      // Text fields
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.input,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        hintStyle: TextStyle(color: colors.textMuted, fontSize: 12),
        border: inputBorder(colors.border),
        enabledBorder: inputBorder(colors.border),
        focusedBorder: inputBorder(colors.secondary),
        errorBorder: inputBorder(colors.error),
        focusedErrorBorder: inputBorder(colors.error),
      ),

      // Primary buttons
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          shape: shape,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),

      // Outlined buttons
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.softAccent,
          side: BorderSide(color: colors.toolbarBorder),
          shape: shape,
        ),
      ),

      // Tabs
      tabBarTheme: TabBarThemeData(
        labelColor: colors.accent,
        unselectedLabelColor: colors.textMuted,
        indicatorColor: colors.secondary,
        dividerColor: colors.border,
        labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),

      // Text selection
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colors.secondary,
        selectionColor: colors.mutedAccent,
        selectionHandleColor: colors.secondary,
      ),
    );
  }
}
