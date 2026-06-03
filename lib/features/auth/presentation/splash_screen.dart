// lib/features/auth/presentation/splash_screen.dart
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Показывается, пока идёт восстановление сессии (AuthLoading).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SizedBox(
          width: 32,
          height: 32,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}
