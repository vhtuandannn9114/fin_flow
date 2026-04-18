import 'package:flutter/material.dart';

import '../core/theme/finflow_theme.dart';
import '../features/shell/presentation/finflow_shell.dart';

class FinflowApp extends StatelessWidget {
  const FinflowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinFlow',
      debugShowCheckedModeBanner: false,
      theme: FinflowTheme.light(),
      home: const FinflowShell(),
    );
  }
}
