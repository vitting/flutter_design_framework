# Flutter Design Framework

A style-driven Flutter UI framework skeleton for building reusable custom widgets.

This project includes:

- Design tokens (colors, spacing, radii, typography)
- Theme setup with extension support
- Base classes for stateless and stateful design components
- Example widgets with immutable style objects

## Project Structure

```text
lib/
 flutter_design_framework.dart   # Public package entrypoint
 src/
  core/                         # Foundation + theme + tokens barrels
  foundation/                   # Base component classes
  tokens/                       # Design tokens
  theme/                        # ThemeData and theme extensions
  widgets/                      # Reusable components
  demo/                         # Showcase screen
```

## Quick Start

Import the framework public entrypoint:

```dart
import 'package:flutter_design_framework/flutter_design_framework.dart';
```

Use the framework theme:

```dart
MaterialApp(
 theme: AppTheme.light(),
 home: const DesignFrameworkDemo(),
)
```

## Using Built-in Widgets

### Button

```dart
AppButton(
 label: 'Save',
 onPressed: () {},
 style: const AppButtonStyle(
  variant: AppButtonVariant.secondary,
  size: ComponentSize.large,
  borderRadius: 16,
 ),
)
```

### Input

```dart
const AppInput(
 label: 'Email',
 hintText: 'you@example.com',
 prefixIcon: Icon(Icons.email_outlined),
 style: AppInputStyle(
  size: ComponentSize.medium,
  borderRadius: 12,
 ),
)
```

### Badge

```dart
const AppBadge(
 label: 'Success',
 icon: Icons.check_circle_outline,
 style: AppBadgeStyle(
  variant: AppBadgeVariant.success,
  size: ComponentSize.medium,
 ),
)
```

### Stateful Examples

```dart
const AppToggleChip(label: 'Wi-Fi', initialValue: true)
```

```dart
AppExpandableCard(
 title: 'More details',
 child: const Text('Expandable content'),
)
```

## How Styling Works

Each component uses an immutable style object.

Pattern:

1. The component defines a default style.
2. A style override is passed from the caller.
3. The component applies override values with copyWith.

This gives you stable defaults plus selective customization.

## Add Custom Styles to Existing Widgets

Override only what you need:

```dart
AppCard(
 style: const AppCardStyle(
  borderRadius: 20,
  elevation: 1,
 ),
 child: const Text('Custom card style'),
)
```

```dart
AppToggleChip(
 label: 'Bluetooth',
 style: const AppToggleChipStyle(
  borderRadius: 10,
  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
 ),
)
```

## Create a New Stateless Component

<!-- markdownlint-disable MD033 -->*/ >
Use DesignComponent<TStyle>.

```dart
@immutable
class AppPillStyle {
 final Color? backgroundColor;
 final EdgeInsetsGeometry? padding;

 const AppPillStyle({this.backgroundColor, this.padding});

  AppPillStyle copyWith({
    Color? backgroundColor,
    EdgeInsetsGeometry? padding,
  }) {
    return AppPillStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      padding: padding ?? this.padding,
    );
 }
}

class AppPill extends DesignComponent<AppPillStyle> {
 final String label;

 const AppPill({super.key, required this.label, super.style});

 @override
 AppPillStyle defaultStyle(BuildContext context) {
  return const AppPillStyle(
   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  );
 }

 @override
 AppPillStyle mergeStyle(AppPillStyle base, AppPillStyle? override) {
    if (override == null) return base;
    return base.copyWith(
      backgroundColor: override.backgroundColor,
      padding: override.padding,
    );
 }

 @override
 Widget buildComponent(BuildContext context, AppPillStyle style) {
  final scheme = Theme.of(context).colorScheme;
  return DecoratedBox(
   decoration: BoxDecoration(
    color: style.backgroundColor ?? scheme.primaryContainer,
    borderRadius: BorderRadius.circular(999),
   ),
   child: Padding(
    padding: style.padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Text(label),
   ),
  );
 }
}
```

## Create a New Stateful Component

<!-- markdownlint-disable MD033 -->*/ >
Use DesignStatefulComponentI<TStyle> and DesignStatefulComponentState<TStyle, TWidget>.

```dart
@immutable
class AppCounterStyle {
 final double? borderRadius;
 const AppCounterStyle({this.borderRadius});

  AppCounterStyle copyWith({double? borderRadius}) {
    return AppCounterStyle(borderRadius: borderRadius ?? this.borderRadius);
 }
}

class AppCounter extends DesignStatefulComponent<AppCounterStyle> {
 const AppCounter({super.key, super.style});

 @override
 State<AppCounter> createState() => _AppCounterState();
}

class _AppCounterState extends DesignStatefulComponentState<AppCounterStyle, AppCounter> {
 int value = 0;

 @override
 AppCounterStyle defaultStyle(BuildContext context) {
  return const AppCounterStyle(borderRadius: 12);
 }

 @override
 AppCounterStyle mergeStyle(AppCounterStyle base, AppCounterStyle? override) {
    if (override == null) return base;
    return base.copyWith(borderRadius: override.borderRadius);
 }

 @override
 Widget buildComponent(BuildContext context, AppCounterStyle style) {
  return Row(
   mainAxisSize: MainAxisSize.min,
   children: [
    IconButton(
     onPressed: () => setState(() => value--),
     icon: const Icon(Icons.remove),
    ),
    Text('$value'),
    IconButton(
     onPressed: () => setState(() => value++),
     icon: const Icon(Icons.add),
    ),
   ],
  );
 }
}
```

## Best Practices for Styles

- Keep style classes immutable.
- Keep all fields nullable so defaults can fill missing values.
- Provide a copyWith method in every style class.
- Store behavior in the widget, visual values in style classes.
- Reuse token values from AppSpacing, AppRadii, and AppColors where possible.

## Demo Reference

See the live usage examples in:

- lib/src/demo/design_framework_demo.dart
