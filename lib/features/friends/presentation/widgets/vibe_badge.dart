// lib/features/friends/presentation/widgets/vibe_badge.dart
//
// Порт ../frontend/src/components/brand/vibe-badge.tsx (вариант soft, size md).
// Бейдж вайба: pill rounded-full с иконкой Lucide + русским лейблом.
// Цвет — из Vibe.color (app_colors.dart). soft = заливка цветом @20% + текст
// цветом вайба. Иконки — отдельный маппинг (как VIBE_ICONS в оригинале),
// лейбл — Vibe.label (единый источник правды).
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

/// Lucide-иконка по вайбу (порт VIBE_ICONS из vibe-badge.tsx).
IconData _vibeIcon(Vibe vibe) {
  switch (vibe) {
    case Vibe.calm:
      return LucideIcons.coffee;
    case Vibe.active:
      return LucideIcons.flame;
    case Vibe.productive:
      return LucideIcons.briefcase;
    case Vibe.romantic:
      return LucideIcons.heart;
    case Vibe.musical:
      return LucideIcons.music;
    case Vibe.gaming:
      return LucideIcons.gamepad2;
    case Vibe.networking:
      return LucideIcons.users;
  }
}

class VibeBadge extends StatelessWidget {
  const VibeBadge({super.key, required this.vibe});

  final Vibe vibe;

  @override
  Widget build(BuildContext context) {
    final color = vibe.color;
    // soft-вариант: фон = color-mix(in oklab, color 20%, transparent), текст = color.
    return Container(
      height: 28, // h-7
      padding: const EdgeInsets.symmetric(horizontal: 12), // px-3
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.20),
        borderRadius: BorderRadius.circular(AppRadius.full), // rounded-full
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_vibeIcon(vibe), size: 14, color: color), // size-3.5
          const SizedBox(width: 6), // gap-1.5
          Text(
            vibe.label,
            style: TextStyle(
              fontSize: 12, // text-xs
              fontWeight: FontWeight.w500, // font-medium
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
