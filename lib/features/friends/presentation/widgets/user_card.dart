// lib/features/friends/presentation/widgets/user_card.dart
//
// Порт ../frontend/src/features/friends/components/user-card.tsx.
// Карточка юзера в списках/поиске: аватар + имя + статус-бейдж + bio, action справа.
//   flex items-center gap-3 rounded-lg border bg-card p-3.
// status деградирует через deriveStatusFromPoints, если бэк не прислал.
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/brand/status_badge.dart';
import '../../../../core/widgets/brand/user_avatar.dart';
import '../../../points/status_helpers.dart';
import '../../data/friends_models.dart';

class UserCard extends StatelessWidget {
  const UserCard({super.key, required this.user, this.action});

  final PublicUser user;

  /// Кнопки/контролы справа. Карточка их не знает.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final status = user.status ?? deriveStatusFromPoints(user.points);

    return Container(
      padding: const EdgeInsets.all(12), // p-3
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg), // rounded-lg
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // flex flex-1 items-center gap-3 min-w-0
          Expanded(
            child: Row(
              children: [
                UserAvatar(
                  src: user.avatarUrl,
                  name: user.displayName,
                  size: 40, // h-10 w-10
                ),
                const SizedBox(width: 12), // gap-3
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          // min-w-0 truncate font-medium
                          Flexible(
                            child: Text(
                              user.displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500, // font-medium
                                color: AppColors.foreground,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8), // gap-2
                          StatusBadge(
                            status: status,
                            size: StatusBadgeSize.md,
                            iconOnly: true,
                          ),
                        ],
                      ),
                      if (user.bio.isNotEmpty)
                        Text(
                          user.bio,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14, // text-sm
                            color: AppColors.mutedForeground,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (action != null) ...[
            const SizedBox(width: 12), // gap-3
            action!, // shrink-0
          ],
        ],
      ),
    );
  }
}
