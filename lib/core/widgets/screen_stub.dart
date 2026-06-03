// lib/core/widgets/screen_stub.dart
//
// Временная заглушка экрана: пустой Scaffold с заголовком.
// Используется, пока соответствующая фича не перенесена с веба.
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ScreenStub extends StatelessWidget {
  const ScreenStub({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: const TextStyle(color: AppColors.textMute),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
