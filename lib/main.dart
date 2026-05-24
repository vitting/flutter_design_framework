import 'package:flutter/material.dart';
import 'package:flutter_design_framework/flutter_design_framework.dart';
import 'src/demo/design_framework_demo.dart';
import 'src/theme/app_theme.dart';

void main() {
  runApp(const DesignFrameworkApp());
}

class DesignFrameworkApp extends StatelessWidget {
  const DesignFrameworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Design Framework',
      theme: AppTheme.light(),
      home: const DesignFrameworkDemo(),
    );
  }
}
