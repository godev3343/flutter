// lib/features/auth/presentation/auth_scaffold.dart
//
// Общий каркас для auth-экранов: центрированный контент, заголовок, подзаголовок.
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.subtitleWidget,
    this.showBack = false,
    this.centerHeader = true,
  });

  final String title;
  final String? subtitle;

  /// Кастомный подзаголовок (например, с акцентом на email). Имеет приоритет
  /// над [subtitle]. Используется на verify-email (Text.rich с email-акцентом).
  final Widget? subtitleWidget;
  final Widget child;
  final bool showBack;

  /// Выравнивание заголовка/подписи по центру (web: text-center).
  final bool centerHeader;

  @override
  Widget build(BuildContext context) {
    final headerAlign =
        centerHeader ? CrossAxisAlignment.center : CrossAxisAlignment.stretch;
    final textAlign = centerHeader ? TextAlign.center : TextAlign.start;

    return Scaffold(
      appBar:
          showBack ? AppBar(backgroundColor: Colors.transparent) : null,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    crossAxisAlignment: headerAlign,
                    children: [
                      Text(
                        title,
                        textAlign: textAlign,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.48,
                        ),
                      ),
                      if (subtitleWidget != null) ...[
                        const SizedBox(height: 6),
                        subtitleWidget!,
                      ] else if (subtitle != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          subtitle!,
                          textAlign: textAlign,
                          style: const TextStyle(color: AppColors.textMute),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 28),
                  child,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
