// lib/core/widgets/app_spinner.dart
//
// Маленький спиннер для loading-состояния кнопок (18×18, strokeWidth 2).
// По умолчанию красится в primaryForeground (для FilledButton поверх primary).
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppSpinner extends StatelessWidget {
  const AppSpinner({
    super.key,
    this.size = 18,
    this.color = AppColors.primaryForeground,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(strokeWidth: 2, color: color),
      );
}
