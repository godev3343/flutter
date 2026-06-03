// lib/core/widgets/brand/user_avatar.dart
//
// Порт ../frontend/src/components/brand/user-avatar.tsx.
// Круглый аватар: фото (object-cover) или инициалы на bg-secondary.
// ring-1 ring-inset ring-border вокруг. Размер задаётся через `size` (px).
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    this.src,
    required this.name,
    this.size = 40,
  });

  final String? src;
  final String name;

  /// Диаметр в логических пикселях. md=40, lg=48, profile=96 (h-24 w-24).
  final double size;

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final hasPhoto = src != null && src!.isNotEmpty;
    // text-xs(12)/sm(14)/base(16)/xl(20) масштабируем от размера.
    final fontSize = (size * 0.36).clamp(12.0, 28.0);

    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.secondary,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border),
      ),
      alignment: Alignment.center,
      child: hasPhoto
          ? Image.network(
              src!,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _Fallback(
                initials: _initials,
                fontSize: fontSize,
              ),
            )
          : _Fallback(initials: _initials, fontSize: fontSize),
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.initials, required this.fontSize});

  final String initials;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      initials,
      style: TextStyle(
        color: AppColors.foreground,
        fontWeight: FontWeight.w600,
        fontSize: fontSize,
      ),
    );
  }
}
