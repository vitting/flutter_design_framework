import 'package:flutter/material.dart';

abstract class DesignComponent<TStyle> extends StatelessWidget {
  final TStyle? style;

  const DesignComponent({super.key, this.style});

  TStyle defaultStyle(BuildContext context);

  TStyle mergeStyle(TStyle base, TStyle? override);

  Widget buildComponent(BuildContext context, TStyle style);

  @override
  Widget build(BuildContext context) {
    final resolvedStyle = mergeStyle(defaultStyle(context), style);
    return buildComponent(context, resolvedStyle);
  }
}

abstract class DesignStatefulComponent<TStyle> extends StatefulWidget {
  final TStyle? style;

  const DesignStatefulComponent({super.key, this.style});
}

abstract class DesignStatefulComponentState<TStyle, TWidget extends DesignStatefulComponent<TStyle>> extends State<TWidget> {
  TStyle defaultStyle(BuildContext context);

  TStyle mergeStyle(TStyle base, TStyle? override);

  Widget buildComponent(BuildContext context, TStyle style);

  @protected
  TStyle get resolvedStyle => mergeStyle(defaultStyle(context), widget.style);

  @override
  Widget build(BuildContext context) {
    return buildComponent(context, resolvedStyle);
  }
}
