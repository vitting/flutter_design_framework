import 'package:flutter/material.dart';

import '../foundation/design_component.dart';

@immutable
class AppExpandableCardStyle {
  final double? borderRadius;
  final EdgeInsetsGeometry? headerPadding;
  final EdgeInsetsGeometry? contentPadding;

  const AppExpandableCardStyle({this.borderRadius, this.headerPadding, this.contentPadding});

  AppExpandableCardStyle copyWith({double? borderRadius, EdgeInsetsGeometry? headerPadding, EdgeInsetsGeometry? contentPadding}) {
    return AppExpandableCardStyle(
      borderRadius: borderRadius ?? this.borderRadius,
      headerPadding: headerPadding ?? this.headerPadding,
      contentPadding: contentPadding ?? this.contentPadding,
    );
  }
}

class AppExpandableCard extends DesignStatefulComponent<AppExpandableCardStyle> {
  final String title;
  final Widget child;
  final bool initiallyExpanded;

  const AppExpandableCard({super.key, required this.title, required this.child, this.initiallyExpanded = false, super.style});

  @override
  State<AppExpandableCard> createState() => _AppExpandableCardState();
}

class _AppExpandableCardState extends DesignStatefulComponentState<AppExpandableCardStyle, AppExpandableCard> {
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = widget.initiallyExpanded;
  }

  @override
  AppExpandableCardStyle defaultStyle(BuildContext context) {
    return const AppExpandableCardStyle(
      borderRadius: 16,
      headerPadding: EdgeInsets.fromLTRB(14, 12, 10, 12),
      contentPadding: EdgeInsets.fromLTRB(14, 0, 14, 14),
    );
  }

  @override
  AppExpandableCardStyle mergeStyle(AppExpandableCardStyle base, AppExpandableCardStyle? override) {
    if (override == null) {
      return base;
    }

    return base.copyWith(
      borderRadius: override.borderRadius,
      headerPadding: override.headerPadding,
      contentPadding: override.contentPadding,
    );
  }

  @override
  Widget buildComponent(BuildContext context, AppExpandableCardStyle style) {
    final scheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(style.borderRadius ?? 16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(style.borderRadius ?? 16),
            onTap: () {
              setState(() {
                _expanded = !_expanded;
              });
            },
            child: Padding(
              padding: style.headerPadding ?? const EdgeInsets.fromLTRB(14, 12, 10, 12),
              child: Row(
                children: [
                  Expanded(child: Text(widget.title, style: Theme.of(context).textTheme.titleMedium)),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(Icons.keyboard_arrow_down_rounded, color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          ClipRect(
            child: AnimatedAlign(
              alignment: Alignment.topCenter,
              duration: const Duration(milliseconds: 220),
              heightFactor: _expanded ? 1 : 0,
              child: Padding(padding: style.contentPadding ?? const EdgeInsets.fromLTRB(14, 0, 14, 14), child: widget.child),
            ),
          ),
        ],
      ),
    );
  }
}
