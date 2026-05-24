import 'package:flutter/material.dart';

import '../foundation/component_size.dart';
import '../foundation/design_component.dart';

@immutable
class AppInputStyle {
  final ComponentSize? size;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final Color? fillColor;
  final Color? borderColor;

  const AppInputStyle({this.size, this.borderRadius, this.contentPadding, this.fillColor, this.borderColor});

  AppInputStyle copyWith({
    ComponentSize? size,
    double? borderRadius,
    EdgeInsetsGeometry? contentPadding,
    Color? fillColor,
    Color? borderColor,
  }) {
    return AppInputStyle(
      size: size ?? this.size,
      borderRadius: borderRadius ?? this.borderRadius,
      contentPadding: contentPadding ?? this.contentPadding,
      fillColor: fillColor ?? this.fillColor,
      borderColor: borderColor ?? this.borderColor,
    );
  }
}

class AppInput extends DesignComponent<AppInputStyle> {
  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const AppInput({
    super.key,
    this.label,
    this.hintText,
    this.controller,
    this.onChanged,
    this.enabled = true,
    this.prefixIcon,
    this.suffixIcon,
    super.style,
  });

  @override
  AppInputStyle defaultStyle(BuildContext context) {
    return const AppInputStyle(
      size: ComponentSize.medium,
      borderRadius: 12,
      contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }

  @override
  AppInputStyle mergeStyle(AppInputStyle base, AppInputStyle? override) {
    if (override == null) {
      return base;
    }

    return base.copyWith(
      size: override.size,
      borderRadius: override.borderRadius,
      contentPadding: override.contentPadding,
      fillColor: override.fillColor,
      borderColor: override.borderColor,
    );
  }

  @override
  Widget buildComponent(BuildContext context, AppInputStyle style) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(style.borderRadius ?? 12);

    final constraints = switch (style.size ?? ComponentSize.medium) {
      ComponentSize.small => const BoxConstraints(minHeight: 40),
      ComponentSize.medium => const BoxConstraints(minHeight: 48),
      ComponentSize.large => const BoxConstraints(minHeight: 56),
    };

    final border = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: style.borderColor ?? scheme.outlineVariant),
    );

    return TextField(
      controller: controller,
      onChanged: onChanged,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        filled: true,
        fillColor: style.fillColor ?? scheme.surface,
        constraints: constraints,
        contentPadding: style.contentPadding,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(borderSide: BorderSide(color: scheme.primary, width: 1.4)),
      ),
    );
  }
}
