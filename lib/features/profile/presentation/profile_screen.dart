// lib/features/profile/presentation/profile_screen.dart
//
// Порт ../frontend/src/app/(app)/profile/page.tsx.
// container max-w-3xl space-y-6 p-4:
//   ProfileHeader (с кнопками Редактировать + Выйти, pointsExtra-ссылками);
//   секция Go Premium / Go for Business (grid sm:cols-2 → stacked на mobile);
//   секция «История чек-инов» + MyCheckinsList.
// Skeleton (h-48 rounded-2xl) пока юзер грузится.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../../auth/application/auth_controller.dart';
import '../../checkins/application/my_checkins_controller.dart';
import '../../checkins/presentation/my_checkins_list.dart';
import 'widgets/profile_edit_sheet.dart';
import 'widgets/profile_header.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  // rootMargin 200px из IntersectionObserver → префетч за 200px до конца.
  void _onScroll() {
    if (_scroll.position.pixels >=
        _scroll.position.maxScrollExtent - 200) {
      ref.read(myCheckinsControllerProvider.notifier).fetchNext();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authControllerProvider);
    final user = state is AuthAuthenticated ? state.user : null;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: user == null
            ? const _ProfileSkeleton()
            : ListView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                children: [
                  ProfileHeader(
                    displayName: user.displayName,
                    avatarUrl: user.avatarUrl,
                    bio: user.bio,
                    friends: user.friendsCount,
                    checkins: user.checkinsCount,
                    points: user.points,
                    status: user.status,
                    topVibes: user.preferredVibes.take(3).toList(),
                    animatePoints: true,
                    pointsExtra: _PointsExtra(
                      onTap: () => showSuccessToast(context, 'Скоро'),
                    ),
                    action: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FilledButton.icon(
                          onPressed: () => showProfileEditSheet(
                            context,
                            displayName: user.displayName,
                            bio: user.bio,
                            avatarUrl: user.avatarUrl,
                            preferredVibes: user.preferredVibes,
                            aiContext: user.aiContext,
                          ),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size(0, 40),
                          ),
                          icon: const Icon(LucideIcons.pencil, size: 16),
                          label: const Text('Редактировать'),
                        ),
                        const SizedBox(width: 8), // gap-2
                        OutlinedButton(
                          onPressed: () => ref
                              .read(authControllerProvider.notifier)
                              .logout(),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 40),
                          ),
                          child: const Text('Выйти'),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24), // space-y-6

                  // grid gap-3 sm:grid-cols-2 → на mobile один столбец.
                  _PremiumButton(
                    icon: LucideIcons.crown,
                    title: 'Go Premium',
                    subtitle: 'Подписка для пользователей',
                    glow: true,
                    onTap: () => showSuccessToast(context, 'Скоро'),
                  ),
                  const SizedBox(height: 12), // gap-3
                  _PremiumButton(
                    icon: LucideIcons.store,
                    title: 'Go for Business',
                    subtitle: 'Подписка для партнёров (B2B)',
                    secondary: true,
                    onTap: () => showSuccessToast(context, 'Скоро'),
                  ),

                  const SizedBox(height: 24), // space-y-6

                  const Text(
                    'История чек-инов',
                    style: TextStyle(
                      fontSize: 18, // text-lg
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16), // space-y-4
                  const MyCheckinsList(),
                ],
              ),
      ),
    );
  }
}

/// Ссылки под бейджем поинтов: История · Достижения · Рейтинг (text-xs primary).
class _PointsExtra extends StatelessWidget {
  const _PointsExtra({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Widget link(String text) => GestureDetector(
          onTap: onTap,
          child: Text(
            text,
            style: const TextStyle(fontSize: 12, color: AppColors.primary),
          ),
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        link('История'),
        const SizedBox(width: 12), // gap-3
        link('Достижения'),
        const SizedBox(width: 12),
        link('Рейтинг'),
      ],
    );
  }
}

/// Кнопка Go Premium / Go for Business — h-auto flex-col items-start py-4.
class _PremiumButton extends StatelessWidget {
  const _PremiumButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.secondary = false,
    this.glow = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool secondary;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final bg = secondary ? AppColors.secondary : AppColors.primary;
    final fg = secondary ? AppColors.secondaryForeground : AppColors.primaryForeground;
    // secondary subtitle → text-mute; primary → fg с opacity 80.
    final subColor =
        secondary ? AppColors.textMute : fg.withValues(alpha: 0.80);

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppRadius.lg), // rounded-lg = 16
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ), // py-4, px-4
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: glow
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.45),
                      blurRadius: 24,
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // items-start
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 16, color: fg), // size-4
                  const SizedBox(width: 8), // gap-2
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600, // font-semibold
                      color: fg,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4), // gap-1
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: subColor), // text-xs
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Skeleton h-48 w-full rounded-2xl (как в page.tsx, пока грузится юзер).
class _ProfileSkeleton extends StatelessWidget {
  const _ProfileSkeleton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16), // p-4
      child: Align(
        alignment: Alignment.topCenter,
        child: Container(
          height: 192, // h-48
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surfaceHi,
            borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
          ),
        ),
      ),
    );
  }
}
