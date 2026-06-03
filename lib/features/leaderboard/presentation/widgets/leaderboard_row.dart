// lib/features/leaderboard/presentation/widgets/leaderboard_row.dart
//
// Порт ../frontend/src/features/leaderboard/components/leaderboard-row.tsx.
// Строка рейтинга: ранг + аватар + имя/статус + поинты.
//   flex items-center gap-3 rounded-lg border bg-card p-3.
// isMe → border-primary/50 + shadow-glow-accent (свечение primary).
// Тап → /profile (свой) либо /users/{id}. hover brightness-110 → pressed-эффект.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/brand/user_avatar.dart';
import '../../data/leaderboard_models.dart';

/// Формат поинтов как toLocaleString("ru-RU") — тысячи через неразрывный
/// пробел (U+00A0). Напр. 1234 → «1 234», 1234567 → «1 234 567».
String formatPointsRu(int value) {
  final digits = value.abs().toString();
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write(' ');
    buf.write(digits[i]);
  }
  return value < 0 ? '-$buf' : buf.toString();
}

class LeaderboardRowItem extends StatefulWidget {
  const LeaderboardRowItem({super.key, required this.row, required this.isMe});

  final LeaderboardRow row;
  final bool isMe;

  @override
  State<LeaderboardRowItem> createState() => _LeaderboardRowItemState();
}

class _LeaderboardRowItemState extends State<LeaderboardRowItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final row = widget.row;
    final isMe = widget.isMe;
    final isTop3 = row.rank <= 3;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () => context.push(isMe ? '/profile' : '/users/${row.id}'),
      child: AnimatedScale(
        // hover brightness-110 → лёгкий pressed-эффект.
        scale: _pressed ? 0.99 : 1,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(12), // p-3
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppRadius.lg), // rounded-lg
            border: Border.all(
              // isMe → border-primary/50
              color: isMe
                  ? AppColors.primary.withValues(alpha: 0.5)
                  : AppColors.border,
            ),
            // isMe → shadow-glow-accent: 0 12px 30px primary/35.
            boxShadow: isMe
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.35),
                      blurRadius: 30,
                      offset: const Offset(0, 12),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              // Ранг: w-7 center, mono/tabular. Топ-3 → primary, иначе textMute.
              SizedBox(
                width: 28, // w-7
                child: Text(
                  '${row.rank}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14, // text-sm
                    fontWeight: isTop3 ? FontWeight.w600 : FontWeight.w400,
                    color: isTop3 ? AppColors.primary : AppColors.textMute,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(width: 12), // gap-3
              UserAvatar(
                src: row.avatarUrl,
                name: row.displayName,
                size: 40, // size-10
              ),
              const SizedBox(width: 12), // gap-3
              // Имя + статус (flex-1, min-w-0).
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        // truncate font-medium
                        Flexible(
                          child: Text(
                            row.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500, // font-medium
                              color: AppColors.foreground,
                            ),
                          ),
                        ),
                        if (isMe) ...[
                          const SizedBox(width: 6), // gap-1.5
                          // text-mono-label text-primary: uppercase + ls .08em.
                          const Text(
                            'ВЫ',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.96, // .08em @ 12px
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (row.status != null)
                      Text(
                        row.status!.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12, // text-xs
                          color: AppColors.mutedForeground,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12), // gap-3
              // Поинты: shrink-0 font-semibold tabular-nums.
              Text(
                formatPointsRu(row.points),
                style: const TextStyle(
                  fontWeight: FontWeight.w600, // font-semibold
                  color: AppColors.foreground,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
