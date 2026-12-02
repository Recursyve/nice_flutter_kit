import "package:flutter/material.dart" as fm;
import "package:material_ui/material_ui.dart" as mui;

/// `introduction_screen` 5+ is built on the standalone `material_ui` package,
/// whose [mui.ButtonStyle] is a different type from Flutter's [fm.ButtonStyle].
///
/// The public onboarding configuration keeps exposing Flutter's
/// [fm.ButtonStyle]; this converts it for `introduction_screen`.
extension NiceMaterialUiButtonStyleAdapter on fm.ButtonStyle {
  mui.ButtonStyle toMaterialUi() {
    return mui.ButtonStyle(
      textStyle: textStyle,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      overlayColor: overlayColor,
      shadowColor: shadowColor,
      surfaceTintColor: surfaceTintColor,
      elevation: elevation,
      padding: padding,
      minimumSize: minimumSize,
      fixedSize: fixedSize,
      maximumSize: maximumSize,
      iconColor: iconColor,
      iconSize: iconSize,
      iconAlignment: iconAlignment == null ? null : mui.IconAlignment.values.byName(iconAlignment!.name),
      side: side,
      shape: shape,
      mouseCursor: mouseCursor,
      visualDensity: visualDensity == null
          ? null
          : mui.VisualDensity(horizontal: visualDensity!.horizontal, vertical: visualDensity!.vertical),
      tapTargetSize: tapTargetSize == null ? null : mui.MaterialTapTargetSize.values.byName(tapTargetSize!.name),
      animationDuration: animationDuration,
      enableFeedback: enableFeedback,
      alignment: alignment,
      splashFactory: NiceMaterialUiButtonStyleAdapter.splashFactoryToMaterialUi(splashFactory),
      backgroundBuilder: backgroundBuilder,
      foregroundBuilder: foregroundBuilder,
    );
  }

  /// Flutter's built-in splash factories are mapped to their `material_ui`
  /// equivalents. A custom factory can't be converted and falls back to the
  /// theme's default.
  static mui.InteractiveInkFeatureFactory? splashFactoryToMaterialUi(fm.InteractiveInkFeatureFactory? factory) {
    if (factory == null) {
      return null;
    }
    if (identical(factory, fm.InkRipple.splashFactory)) {
      return mui.InkRipple.splashFactory;
    }
    if (identical(factory, fm.InkSplash.splashFactory)) {
      return mui.InkSplash.splashFactory;
    }
    if (identical(factory, fm.InkSparkle.splashFactory)) {
      return mui.InkSparkle.splashFactory;
    }
    if (identical(factory, fm.NoSplash.splashFactory)) {
      return mui.NoSplash.splashFactory;
    }
    return null;
  }
}
