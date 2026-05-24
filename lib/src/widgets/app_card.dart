import 'package:flutter/material.dart';

import '../foundation/design_component.dart';
import '../tokens/app_radii.dart';
import '../tokens/app_spacing.dart';

@immutable
class AppCardStyle {
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final double? borderRadius;
  final double? elevation;

  const AppCardStyle({this.padding, this.backgroundColor, this.borderRadius, this.elevation});

  AppCardStyle copyWith({EdgeInsetsGeometry? padding, Color? backgroundColor, double? borderRadius, double? elevation}) {
    return AppCardStyle(
      padding: padding ?? this.padding,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
      elevation: elevation ?? this.elevation,
    );
  }
}

class AppCard extends DesignComponent<AppCardStyle> {
  final Widget child;

  const AppCard({super.key, required this.child, super.style});

  @override
  AppCardStyle defaultStyle(BuildContext context) {
    return const AppCardStyle(padding: EdgeInsets.all(AppSpacing.md), borderRadius: AppRadii.md, elevation: 0);
  }

  @override
  AppCardStyle mergeStyle(AppCardStyle base, AppCardStyle? override) {
    if (override == null) {
      return base;
    }

    return base.copyWith(
      padding: override.padding,
      backgroundColor: override.backgroundColor,
      borderRadius: override.borderRadius,
      elevation: override.elevation,
    );
  }

  @override
  Widget buildComponent(BuildContext context, AppCardStyle style) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      color: style.backgroundColor ?? scheme.surface,
      elevation: style.elevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(style.borderRadius ?? AppRadii.md),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(padding: style.padding ?? const EdgeInsets.all(AppSpacing.md), child: child),
    );
  }
}
