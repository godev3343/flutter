// lib/features/profile/presentation/widgets/profile_header.dart
//
// Порт ../frontend/src/features/friends/components/profile-header.tsx.
// Карточка rounded-2xl border bg-card p-6 с vibe-градиентным фоном
// (getProfileGradient): аватар h-24 + имя/статус/био/статы/экшены.
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/brand/points_badge.dart';
import '../../../../core/widgets/brand/status_badge.dart';
import '../../../../core/widgets/brand/user_avatar.dart';
import '../../../auth/data/auth_models.dart';
import '../../../points/status_helpers.dart';

/// Накладные радиальные слои для vibe-градиента шапки (порт getProfileGradient).
/// 0 вайбов → lime fade из угла; 1 → vibe + lime; 2+ → vibeA + vibeB.
List<Widget> _gradientLayers(List<Vibe> vibes) {
  const accent = AppColors.primary; // oklch(0.88 0.18 130)

  Widget blob(Alignment center, Color color, double opacity, double radius) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: center,
            radius: radius,
            colors: [color.withValues(alpha: opacity), color.withValues(alpha: 0)],
            stops: const [0.0, 0.6],
          ),
        ),
      ),
    );
  }

  if (vibes.isEmpty) {
    return [blob(Alignment.topLeft, accent, 0.35, 1.2)];
  }
  final a = vibes[0].color;
  if (vibes.length == 1) {
    return [
      blob(Alignment.topLeft, a, 0.50, 1.2),
      blob(Alignment.bottomRight, accent, 0.25, 0.9),
    ];
  }
  final b = vibes[1].color;
  return [
    blob(Alignment.topLeft, a, 0.45, 1.2),
    blob(Alignment.bottomRight, b, 0.30, 0.9),
  ];
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.displayName,
    required this.avatarUrl,
    required this.bio,
    required this.friends,
    required this.checkins,
    required this.points,
    this.status,
    this.topVibes = const [],
    this.animatePoints = false,
    required this.pointsExtra,
    required this.action,
  });

  final String displayName;
  final String avatarUrl;
  final String bio;
  final int friends;
  final int checkins;
  final int points;
  final UserStatus? status;
  final List<Vibe> topVibes;
  final bool animatePoints;
  final Widget pointsExtra;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final effectiveStatus = status ?? deriveStatusFromPoints(points);
    final vibes = topVibes.take(3).toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppRadius.xl2),
        ),
        child: Stack(
          children: [
            ..._gradientLayers(vibes),
            Padding(
              padding: const EdgeInsets.all(24), // p-6
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UserAvatar(
                    src: avatarUrl.isEmpty ? null : avatarUrl,
                    name: displayName,
                    size: 96, // h-24 w-24
                  ),
                  const SizedBox(height: 24), // gap-6 (mobile stacked)
                  // flex-1 space-y-3
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8, // gap-2
                    runSpacing: 8,
                    children: [
                      Text(
                        displayName,
                        style: const TextStyle(
                          fontSize: 30, // text-3xl
                          fontWeight: FontWeight.w700,
                          height: 1.05,
                        ),
                      ),
                      StatusBadge(status: effectiveStatus),
                    ],
                  ),
                  if (bio.isNotEmpty) ...[
                    const SizedBox(height: 4), // mt-1
                    Text(
                      bio,
                      style: const TextStyle(color: AppColors.mutedForeground),
                    ),
                  ],
                  const SizedBox(height: 12), // space-y-3
                  // Статы: Друзей · Чек-инов · PointsBadge + extra (gap-4)
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 16, // gap-4
                    runSpacing: 12,
                    children: [
                      _Stat(label: 'Друзей', value: friends),
                      _Stat(label: 'Чек-инов', value: checkins),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PointsBadge(
                            points: points,
                            animateChange: animatePoints,
                          ),
                          const SizedBox(width: 12), // gap-3
                          pointsExtra,
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8), // pt-2
                  action,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$value',
          style: const TextStyle(
            fontSize: 18, // text-lg
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 12, // text-xs
            letterSpacing: 0.5, // tracking-wide
            color: AppColors.mutedForeground,
          ),
        ),
      ],
    );
  }
}
