// lib/features/checkins/presentation/checkin_card.dart
//
// Порт ../frontend/src/features/checkins/components/checkin-card.tsx.
// article: border bg-card rounded-2xl p-4, gap-3.
//   header: avatar md + имя/место + относительное время (ml-auto);
//   опц. квадратное фото rounded-xl; комментарий; footer — кнопка лайка
//   (Heart, заливка rose-500 когда лайкнут) + счётчик.
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/brand/user_avatar.dart';
import '../data/checkin_models.dart';
import 'relative_time.dart';

class CheckinCard extends StatelessWidget {
  const CheckinCard({
    super.key,
    required this.checkin,
    required this.onLike,
    this.likePending = false,
  });

  final CheckIn checkin;
  final VoidCallback onLike;
  final bool likePending;

  @override
  Widget build(BuildContext context) {
    final photo = checkin.photoUrl;

    return Container(
      padding: const EdgeInsets.all(16), // p-4
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header — gap-3
          Row(
            children: [
              UserAvatar(
                src: checkin.author.avatarUrl,
                name: checkin.author.displayName,
                size: 40, // md
              ),
              const SizedBox(width: 12), // gap-3
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      checkin.author.displayName,
                      style: const TextStyle(
                        fontSize: 14, // text-sm
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      checkin.place.name,
                      style: const TextStyle(
                        fontSize: 12, // text-xs
                        color: AppColors.mutedForeground,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                relativeTimeRu(checkin.createdAt),
                style: const TextStyle(
                  fontSize: 12, // text-xs
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),

          if (photo != null && photo.isNotEmpty) ...[
            const SizedBox(height: 12), // gap-3
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-xl = 24
              child: AspectRatio(
                aspectRatio: 1, // aspect-square
                child: Image.network(
                  photo,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const ColoredBox(color: AppColors.surfaceHi),
                ),
              ),
            ),
          ],

          if (checkin.comment != null && checkin.comment!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              checkin.comment!,
              style: const TextStyle(fontSize: 14, height: 1.5), // leading-relaxed
            ),
          ],

          const SizedBox(height: 12),
          // footer — ghost кнопка лайка
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: likePending ? null : onLike,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.foreground,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: Icon(
                LucideIcons.heart,
                size: 16,
                color: checkin.isLiked ? AppColors.rose : AppColors.foreground,
              ),
              label: Text(
                '${checkin.likesCount}',
                // tabular-nums — счётчик не дёргается по ширине при лайке.
                style: const TextStyle(
                  fontSize: 14,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
