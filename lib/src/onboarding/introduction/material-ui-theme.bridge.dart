import "package:flutter/material.dart" as fm;
import "package:flutter/widgets.dart";
import "package:material_ui/material_ui.dart" as mui;
import "package:nice_flutter_kit/src/onboarding/introduction/material-ui-button-style.adapter.dart";

/// `introduction_screen` 5+ is built on the standalone `material_ui` package,
/// which reads its own [mui.Theme] and [mui.MaterialLocalizations], not the
/// ones an app configures through `package:flutter/material.dart`.
///
/// Without this bridge, the introduction screen falls back to the default
/// Material theme (Roboto, default colors, default TextButton sizes). It rebuilds a [mui.Theme] from the
/// app's Flutter theme, and makes sure `material_ui` localizations are
/// available for the current locale.
class NiceMaterialUiThemeBridge extends StatelessWidget {
  final Widget child;

  const NiceMaterialUiThemeBridge({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = fm.Theme.of(context);

    return mui.Theme(
      data: _themeData(theme),
      child: Localizations.override(
        context: context,
        delegates: const [mui.GlobalMaterialLocalizations.delegate],
        child: child,
      ),
    );
  }

  static mui.ThemeData _themeData(fm.ThemeData theme) {
    return mui.ThemeData(
      useMaterial3: theme.useMaterial3,
      colorScheme: _colorScheme(theme.colorScheme),
      textTheme: _textTheme(theme.textTheme),
      scaffoldBackgroundColor: theme.scaffoldBackgroundColor,
      canvasColor: theme.canvasColor,
      splashColor: theme.splashColor,
      highlightColor: theme.highlightColor,
      visualDensity: mui.VisualDensity(
        horizontal: theme.visualDensity.horizontal,
        vertical: theme.visualDensity.vertical,
      ),
      materialTapTargetSize: mui.MaterialTapTargetSize.values.byName(theme.materialTapTargetSize.name),
      platform: theme.platform,
      splashFactory: NiceMaterialUiButtonStyleAdapter.splashFactoryToMaterialUi(theme.splashFactory),
      // introduction_screen builds its buttons with material_ui's TextButton,
      // which only reads material_ui's TextButtonTheme.
      textButtonTheme: mui.TextButtonThemeData(style: theme.textButtonTheme.style?.toMaterialUi()),
    );
  }

  static mui.ColorScheme _colorScheme(fm.ColorScheme colors) {
    return mui.ColorScheme(
      brightness: colors.brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      onPrimaryContainer: colors.onPrimaryContainer,
      primaryFixed: colors.primaryFixed,
      primaryFixedDim: colors.primaryFixedDim,
      onPrimaryFixed: colors.onPrimaryFixed,
      onPrimaryFixedVariant: colors.onPrimaryFixedVariant,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      secondaryContainer: colors.secondaryContainer,
      onSecondaryContainer: colors.onSecondaryContainer,
      secondaryFixed: colors.secondaryFixed,
      secondaryFixedDim: colors.secondaryFixedDim,
      onSecondaryFixed: colors.onSecondaryFixed,
      onSecondaryFixedVariant: colors.onSecondaryFixedVariant,
      tertiary: colors.tertiary,
      onTertiary: colors.onTertiary,
      tertiaryContainer: colors.tertiaryContainer,
      onTertiaryContainer: colors.onTertiaryContainer,
      tertiaryFixed: colors.tertiaryFixed,
      tertiaryFixedDim: colors.tertiaryFixedDim,
      onTertiaryFixed: colors.onTertiaryFixed,
      onTertiaryFixedVariant: colors.onTertiaryFixedVariant,
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorContainer,
      onErrorContainer: colors.onErrorContainer,
      surface: colors.surface,
      onSurface: colors.onSurface,
      surfaceDim: colors.surfaceDim,
      surfaceBright: colors.surfaceBright,
      surfaceContainerLowest: colors.surfaceContainerLowest,
      surfaceContainerLow: colors.surfaceContainerLow,
      surfaceContainer: colors.surfaceContainer,
      surfaceContainerHigh: colors.surfaceContainerHigh,
      surfaceContainerHighest: colors.surfaceContainerHighest,
      onSurfaceVariant: colors.onSurfaceVariant,
      outline: colors.outline,
      outlineVariant: colors.outlineVariant,
      shadow: colors.shadow,
      scrim: colors.scrim,
      inverseSurface: colors.inverseSurface,
      onInverseSurface: colors.onInverseSurface,
      inversePrimary: colors.inversePrimary,
      surfaceTint: colors.surfaceTint,
    );
  }

  static mui.TextTheme _textTheme(fm.TextTheme text) {
    return mui.TextTheme(
      displayLarge: text.displayLarge,
      displayMedium: text.displayMedium,
      displaySmall: text.displaySmall,
      headlineLarge: text.headlineLarge,
      headlineMedium: text.headlineMedium,
      headlineSmall: text.headlineSmall,
      titleLarge: text.titleLarge,
      titleMedium: text.titleMedium,
      titleSmall: text.titleSmall,
      bodyLarge: text.bodyLarge,
      bodyMedium: text.bodyMedium,
      bodySmall: text.bodySmall,
      labelLarge: text.labelLarge,
      labelMedium: text.labelMedium,
      labelSmall: text.labelSmall,
    );
  }
}
