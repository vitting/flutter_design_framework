import 'package:flutter/material.dart';

import '../foundation/component_size.dart';
import '../foundation/design_component.dart';

enum AppBadgeVariant { neutral, info, success, warning, danger }

@immutable
class AppBadgeStyle {
  final AppBadgeVariant? variant;
  final ComponentSize? size;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;

  const AppBadgeStyle({this.variant, this.size, this.borderRadius, this.padding});

  AppBadgeStyle copyWith({AppBadgeVariant? variant, ComponentSize? size, double? borderRadius, EdgeInsetsGeometry? padding}) {
    return AppBadgeStyle(
      variant: variant ?? this.variant,
      size: size ?? this.size,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
    );
  }
}

class AppBadge extends DesignComponent<AppBadgeStyle> {
  final String label;
  final IconData? icon;

  const AppBadge({super.key, required this.label, this.icon, super.style});

  @override
  AppBadgeStyle defaultStyle(BuildContext context) {
    return const AppBadgeStyle(
      variant: AppBadgeVariant.neutral,
      size: ComponentSize.medium,
      borderRadius: 999,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    );
  }

  @override
  AppBadgeStyle mergeStyle(AppBadgeStyle base, AppBadgeStyle? override) {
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

  @override
  Widget buildComponent(BuildContext context, AppBadgeStyle style) {
    final scheme = Theme.of(context).colorScheme;

    final (fg, bg) = switch (style.variant ?? AppBadgeVariant.neutral) {
      AppBadgeVariant.neutral => (scheme.onSurfaceVariant, scheme.surfaceContainerHighest),
      AppBadgeVariant.info => (scheme.onPrimaryContainer, scheme.primaryContainer),
      AppBadgeVariant.success => (scheme.onTertiaryContainer, scheme.tertiaryContainer),
      AppBadgeVariant.warning => (scheme.onSecondaryContainer, scheme.secondaryContainer),
      AppBadgeVariant.danger => (scheme.onErrorContainer, scheme.errorContainer),
    };

    final textStyle = switch (style.size ?? ComponentSize.medium) {
      ComponentSize.small => Theme.of(context).textTheme.labelSmall,
      ComponentSize.medium => Theme.of(context).textTheme.labelMedium,
      ComponentSize.large => Theme.of(context).textTheme.labelLarge,
    };

    return DecoratedBox(
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(style.borderRadius ?? 999)),
      child: Padding(
        padding: style.padding ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 14, color: fg), const SizedBox(width: 6)],
            Text(label, style: textStyle?.copyWith(color: fg)),
          ],
        ),
      ),
    );
  }
}
