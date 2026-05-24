import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';

@immutable
class DesignThemeExtension extends ThemeExtension<DesignThemeExtension> {
  final Color cardBackground;
  final Color subtleText;

  const DesignThemeExtension({this.cardBackground = AppColors.surfaceVariant, this.subtleText = AppColors.textSecondary});

  @override
  DesignThemeExtension copyWith({Color? cardBackground, Color? subtleText}) {
    return DesignThemeExtension(cardBackground: cardBackground ?? this.cardBackground, subtleText: subtleText ?? this.subtleText);
  }

  @override
  DesignThemeExtension lerp(covariant ThemeExtension<DesignThemeExtension>? other, double t) {
    if (other is! DesignThemeExtension) {
      return this;
    }

    return DesignThemeExtension(
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t) ?? cardBackground,
      subtleText: Color.lerp(subtleText, other.subtleText, t) ?? subtleText,
    );
  }
}
