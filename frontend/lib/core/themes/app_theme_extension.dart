import 'package:material_ui/material_ui.dart';

@immutable
class RobnettLabColors extends ThemeExtension<RobnettLabColors> {
  final Color canvas, panel, elevated, input;
  final Color terminal, border, grid, iconBackground;
  final Color interfaceBackground, toolbarBorder;
  final Color primary, secondary, accent;
  final Color softAccent, mutedAccent, onPrimary;

  final Color textPrimary, textBody, textSecondary;
  final Color textMuted, textLabel, breadcrumbText;
  final Color deviceLabel;

  final Color router, routerBackground, routerIcon;
  final Color routerText;

  final Color networkSwitch, switchBackground;
  final Color switchIcon, switchText;

  final Color endDevice, endDeviceBackground;

  final Color cable, activePort, inactivePort;
  final Color online, offline, success;
  final Color connectedText, warning, error;

  const RobnettLabColors({
    required this.canvas,
    required this.panel,
    required this.elevated,
    required this.input,
    required this.terminal,
    required this.border,
    required this.grid,
    required this.iconBackground,
    required this.interfaceBackground,
    required this.toolbarBorder,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.softAccent,
    required this.mutedAccent,
    required this.onPrimary,
    required this.textPrimary,
    required this.textBody,
    required this.textSecondary,
    required this.textMuted,
    required this.textLabel,
    required this.breadcrumbText,
    required this.deviceLabel,
    required this.router,
    required this.routerBackground,
    required this.routerIcon,
    required this.routerText,
    required this.networkSwitch,
    required this.switchBackground,
    required this.switchIcon,
    required this.switchText,
    required this.endDevice,
    required this.endDeviceBackground,
    required this.cable,
    required this.activePort,
    required this.inactivePort,
    required this.online,
    required this.offline,
    required this.success,
    required this.connectedText,
    required this.warning,
    required this.error,
  });

  // Alternative semantic names
  Color get background => canvas;
  Color get canvasGrid => grid;
  Color get brandAccent => secondary;
  Color get brandSoft => softAccent;
  Color get brandMuted => mutedAccent;
  Color get link => cable;

  @override
  RobnettLabColors copyWith({
    Color? canvas,
    Color? panel,
    Color? elevated,
    Color? input,
    Color? terminal,
    Color? border,
    Color? grid,
    Color? iconBackground,
    Color? interfaceBackground,
    Color? toolbarBorder,
    Color? primary,
    Color? secondary,
    Color? accent,
    Color? softAccent,
    Color? mutedAccent,
    Color? onPrimary,
    Color? textPrimary,
    Color? textBody,
    Color? textSecondary,
    Color? textMuted,
    Color? textLabel,
    Color? breadcrumbText,
    Color? deviceLabel,
    Color? router,
    Color? routerBackground,
    Color? routerIcon,
    Color? routerText,
    Color? networkSwitch,
    Color? switchBackground,
    Color? switchIcon,
    Color? switchText,
    Color? endDevice,
    Color? endDeviceBackground,
    Color? cable,
    Color? activePort,
    Color? inactivePort,
    Color? online,
    Color? offline,
    Color? success,
    Color? connectedText,
    Color? warning,
    Color? error,
  }) {
    return RobnettLabColors(
      canvas: canvas ?? this.canvas,
      panel: panel ?? this.panel,
      elevated: elevated ?? this.elevated,
      input: input ?? this.input,
      terminal: terminal ?? this.terminal,
      border: border ?? this.border,
      grid: grid ?? this.grid,
      iconBackground: iconBackground ?? this.iconBackground,
      interfaceBackground: interfaceBackground ?? this.interfaceBackground,
      toolbarBorder: toolbarBorder ?? this.toolbarBorder,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      softAccent: softAccent ?? this.softAccent,
      mutedAccent: mutedAccent ?? this.mutedAccent,
      onPrimary: onPrimary ?? this.onPrimary,
      textPrimary: textPrimary ?? this.textPrimary,
      textBody: textBody ?? this.textBody,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textLabel: textLabel ?? this.textLabel,
      breadcrumbText: breadcrumbText ?? this.breadcrumbText,
      deviceLabel: deviceLabel ?? this.deviceLabel,
      router: router ?? this.router,
      routerBackground: routerBackground ?? this.routerBackground,
      routerIcon: routerIcon ?? this.routerIcon,
      routerText: routerText ?? this.routerText,
      networkSwitch: networkSwitch ?? this.networkSwitch,
      switchBackground: switchBackground ?? this.switchBackground,
      switchIcon: switchIcon ?? this.switchIcon,
      switchText: switchText ?? this.switchText,
      endDevice: endDevice ?? this.endDevice,
      endDeviceBackground: endDeviceBackground ?? this.endDeviceBackground,
      cable: cable ?? this.cable,
      activePort: activePort ?? this.activePort,
      inactivePort: inactivePort ?? this.inactivePort,
      online: online ?? this.online,
      offline: offline ?? this.offline,
      success: success ?? this.success,
      connectedText: connectedText ?? this.connectedText,
      warning: warning ?? this.warning,
      error: error ?? this.error,
    );
  }

  @override
  RobnettLabColors lerp(covariant RobnettLabColors? other, double t) {
    if (other == null) return this;

    return RobnettLabColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      panel: Color.lerp(panel, other.panel, t)!,
      elevated: Color.lerp(elevated, other.elevated, t)!,
      input: Color.lerp(input, other.input, t)!,
      terminal: Color.lerp(terminal, other.terminal, t)!,
      border: Color.lerp(border, other.border, t)!,
      grid: Color.lerp(grid, other.grid, t)!,
      iconBackground: Color.lerp(iconBackground, other.iconBackground, t)!,
      interfaceBackground: Color.lerp(
        interfaceBackground,
        other.interfaceBackground,
        t,
      )!,
      toolbarBorder: Color.lerp(toolbarBorder, other.toolbarBorder, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      softAccent: Color.lerp(softAccent, other.softAccent, t)!,
      mutedAccent: Color.lerp(mutedAccent, other.mutedAccent, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textBody: Color.lerp(textBody, other.textBody, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textLabel: Color.lerp(textLabel, other.textLabel, t)!,
      breadcrumbText: Color.lerp(breadcrumbText, other.breadcrumbText, t)!,
      deviceLabel: Color.lerp(deviceLabel, other.deviceLabel, t)!,
      router: Color.lerp(router, other.router, t)!,
      routerBackground: Color.lerp(
        routerBackground,
        other.routerBackground,
        t,
      )!,
      routerIcon: Color.lerp(routerIcon, other.routerIcon, t)!,
      routerText: Color.lerp(routerText, other.routerText, t)!,
      networkSwitch: Color.lerp(networkSwitch, other.networkSwitch, t)!,
      switchBackground: Color.lerp(
        switchBackground,
        other.switchBackground,
        t,
      )!,
      switchIcon: Color.lerp(switchIcon, other.switchIcon, t)!,
      switchText: Color.lerp(switchText, other.switchText, t)!,
      endDevice: Color.lerp(endDevice, other.endDevice, t)!,
      endDeviceBackground: Color.lerp(
        endDeviceBackground,
        other.endDeviceBackground,
        t,
      )!,
      cable: Color.lerp(cable, other.cable, t)!,
      activePort: Color.lerp(activePort, other.activePort, t)!,
      inactivePort: Color.lerp(inactivePort, other.inactivePort, t)!,
      online: Color.lerp(online, other.online, t)!,
      offline: Color.lerp(offline, other.offline, t)!,
      success: Color.lerp(success, other.success, t)!,
      connectedText: Color.lerp(connectedText, other.connectedText, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}

// BuildContext extensions
extension RobnettLabThemeContext on BuildContext {
  RobnettLabColors get colors => Theme.of(this).extension<RobnettLabColors>()!;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
