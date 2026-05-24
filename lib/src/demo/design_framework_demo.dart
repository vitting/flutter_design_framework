import 'package:flutter/material.dart';

import '../design_framework.dart';

class DesignFrameworkDemo extends StatelessWidget {
  const DesignFrameworkDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Design Framework Skeleton')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text('Base widgets for custom UI components', style: textTheme.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Use the style objects and the DesignComponent base class to build '
            'new widgets with consistent APIs.',
            style: textTheme.bodyMedium?.copyWith(color: context.designTheme.subtleText),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Buttons', style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(label: 'Primary', onPressed: () {}, leading: const Icon(Icons.check)),
                    AppButton(
                      label: 'Secondary',
                      onPressed: () {},
                      style: const AppButtonStyle(variant: AppButtonVariant.secondary),
                    ),
                    AppButton(
                      label: 'Danger',
                      onPressed: () {},
                      style: const AppButtonStyle(variant: AppButtonVariant.danger, size: ComponentSize.small),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Input', style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                const AppInput(label: 'Email', hintText: 'you@example.com', prefixIcon: Icon(Icons.email_outlined)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Badges', style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                const Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppBadge(label: 'Neutral'),
                    AppBadge(
                      label: 'Info',
                      icon: Icons.info_outline,
                      style: AppBadgeStyle(variant: AppBadgeVariant.info),
                    ),
                    AppBadge(
                      label: 'Success',
                      icon: Icons.check_circle_outline,
                      style: AppBadgeStyle(variant: AppBadgeVariant.success),
                    ),
                    AppBadge(
                      label: 'Warning',
                      icon: Icons.warning_amber_outlined,
                      style: AppBadgeStyle(variant: AppBadgeVariant.warning),
                    ),
                    AppBadge(
                      label: 'Danger',
                      icon: Icons.error_outline,
                      style: AppBadgeStyle(variant: AppBadgeVariant.danger),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Stateful: Toggle Chips', style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                const Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppToggleChip(label: 'Wi-Fi', initialValue: true),
                    AppToggleChip(label: 'Bluetooth'),
                    AppToggleChip(label: 'Notifications', initialValue: true),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppExpandableCard(
            style: const AppExpandableCardStyle(borderRadius: 24),
            title: 'Stateful: Expandable Card',
            initiallyExpanded: false,
            child: Text(
              'This card uses DesignStatefulComponent and keeps its own expanded '
              'state while still consuming a reusable immutable style object.',
              style: textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            style: const AppCardStyle(elevation: 1),
            child: Text(
              'Create your own widget by extending DesignComponent<TStyle>. '
              'Keep widget behavior in the widget class and visual customization '
              'in immutable style classes.',
              style: textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
