import 'package:flutter/material.dart';

import '../foundation/design_component.dart';

@immutable
class AppToggleChipStyle {
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;

  const AppToggleChipStyle({this.borderRadius, this.padding});

  AppToggleChipStyle copyWith({double? borderRadius, EdgeInsetsGeometry? padding}) {
    return AppToggleChipStyle(borderRadius: borderRadius ?? this.borderRadius, padding: padding ?? this.padding);
  }
}

class AppToggleChip extends DesignStatefulComponent<AppToggleChipStyle> {
  final bool initialValue;
  final String label;
  final ValueChanged<bool>? onChanged;

  const AppToggleChip({super.key, required this.label, this.initialValue = false, this.onChanged, super.style});

  @override
  State<AppToggleChip> createState() => _AppToggleChipState();
}

class _AppToggleChipState extends DesignStatefulComponentState<AppToggleChipStyle, AppToggleChip> {
  late bool _isSelected;

  @override
  Widget buildComponent(BuildContext context, AppToggleChipStyle style) {
    final scheme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(style.borderRadius ?? 999),
      onTap: () {
        setState(() {
          _isSelected = !_isSelected;
        });
        widget.onChanged?.call(_isSelected);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: style.padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _isSelected ? scheme.primaryContainer : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(style.borderRadius ?? 999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_isSelected ? Icons.check_circle : Icons.circle_outlined, size: 16, color: scheme.onSurfaceVariant),
            const SizedBox(width: 8),
            Text(
              widget.label,
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: _isSelected ? scheme.onPrimaryContainer : scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  @override
  AppToggleChipStyle defaultStyle(BuildContext context) {
    return const AppToggleChipStyle(borderRadius: 999, padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8));
  }

  @override
  void initState() {
    super.initState();
    _isSelected = widget.initialValue;
  }

  @override
  AppToggleChipStyle mergeStyle(AppToggleChipStyle base, AppToggleChipStyle? override) {
    if (override == null) {
      return base;
    }

    return base.copyWith(borderRadius: override.borderRadius, padding: override.padding);
  }
}
