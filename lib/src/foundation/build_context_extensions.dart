import 'package:flutter/material.dart';

import '../theme/design_theme_extension.dart';

extension BuildContextThemeX on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colors => theme.colorScheme;

  DesignThemeExtension get designTheme => theme.extension<DesignThemeExtension>() ?? const DesignThemeExtension();
}
