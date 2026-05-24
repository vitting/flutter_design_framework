import 'package:flutter/material.dart';

import '../foundation/component_size.dart';
import '../foundation/design_component.dart';

enum AppButtonVariant { primary, secondary, danger }

@immutable
class AppButtonStyle {
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final ComponentSize? size;
  final AppButtonVariant? variant;

  const AppButtonStyle({this.variant, this.size, this.borderRadius, this.padding});

  AppButtonStyle copyWith({AppButtonVariant? variant, ComponentSize? size, double? borderRadius, EdgeInsetsGeometry? padding}) {
    return AppButtonStyle(
      variant: variant ?? this.variant,
      size: size ?? this.size,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
    );
  }
}

class AppButton extends DesignComponent<AppButtonStyle> {
  final String label;
  final Widget? leading;
  final VoidCallback? onPressed;

  const AppButton({super.key, required this.label, this.onPressed, this.leading, super.style});

  @override
  Widget buildComponent(BuildContext context, AppButtonStyle style) {
    final scheme = Theme.of(context).colorScheme;

    final (fg, bg) = switch (style.variant ?? AppButtonVariant.primary) {
      AppButtonVariant.primary => (scheme.onPrimary, scheme.primary),
      AppButtonVariant.secondary => (scheme.primary, scheme.primaryContainer),
      AppButtonVariant.danger => (scheme.onError, scheme.error),
    };

    final minimumSize = switch (style.size ?? ComponentSize.medium) {
      ComponentSize.small => const Size(0, 36),
      ComponentSize.medium => const Size(0, 44),
      ComponentSize.large => const Size(0, 52),
    };

    return FilledButton.icon(
      onPressed: onPressed,
      icon: leading ?? const SizedBox.shrink(),
      label: Text(label),
      style: FilledButton.styleFrom(
        foregroundColor: fg,
        backgroundColor: bg,
        minimumSize: minimumSize,
        padding: style.padding,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(style.borderRadius ?? 12)),
      ),
    );
  }

  @override
  AppButtonStyle defaultStyle(BuildContext context) {
    return const AppButtonStyle(
      variant: AppButtonVariant.primary,
      size: ComponentSize.medium,
      borderRadius: 12,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    );
  }

  @override
  AppButtonStyle mergeStyle(AppButtonStyle base, AppButtonStyle? override) {
    if (override == null) {
      return base;
    }

    return base.copyWith(
      variant: override.variant,
      size: override.size,
      borderRadius: override.borderRadius,
      padding: override.padding,
    );
  }
}
