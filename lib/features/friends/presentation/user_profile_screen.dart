// lib/features/friends/presentation/user_profile_screen.dart
//
// Профиль чужого юзера /users/:id. Порт ../frontend/src/app/(app)/users/[id]/
// {page,loading,error}.tsx.
//   id парсится int.tryParse → если null, экран «Некорректный ID» без запросов;
//   loading → skeleton по составу loading.tsx (h-48 + h-10 + 2×h-24);
//   error → заголовок + пояснение + «Повторить»/«К друзьям» (error.tsx, без Sentry);
//   friendship_status == self → редирект на /profile (replace), пустой экран;
//   данные → ProfileHeader + секция вайбов (VibeMatchRing + VibeBadge'ы).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import 'package:go_app/features/friends/lib/vibe_match.dart';

import '../../auth/application/auth_controller.dart';
import '../../profile/presentation/widgets/profile_header.dart';
import '../application/friends_controllers.dart';
import '../data/friends_models.dart';
import 'widgets/friendship_button.dart';
import 'widgets/vibe_badge.dart';

class UserProfileScreen extends ConsumerWidget {
  const UserProfileScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final parsed = int.tryParse(id);

    // id НЕ конечное число → ошибка без запросов (как page.tsx).
    if (parsed == null) {
      return const _Container(
        child: Text(
          'Некорректный ID пользователя',
          style: TextStyle(color: AppColors.destructive),
        ),
      );
    }

    final async = ref.watch(userProfileProvider(parsed));

    return async.when(
      loading: () => const _Container(child: _ProfileSkeleton()),
      error: (_, _) => _Container(child: _ProfileError(id: parsed)),
      data: (data) {
        // Открыли свой профиль — планируем редирект после кадра, не в build
        // синхронно. Пока возвращаем пустой плейсхолдер.
        if (data.friendshipStatus == FriendshipStatus.self) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) context.go('/profile');
          });
          return const Scaffold(body: SizedBox.shrink());
        }
        return _Container(child: _ProfileBody(data: data));
      },
    );
  }
}

/// Обёртка: max-w-3xl p-4, по центру. Скролл — для контента.
class _Container extends StatelessWidget {
  const _Container({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120), // p-4 + запас под навбар
          children: [child],
        ),
      ),
    );
  }
}

class _ProfileBody extends ConsumerWidget {
  const _ProfileBody({required this.data});

  final UserProfile data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theirVibes = data.preferredVibes;
    final auth = ref.watch(authControllerProvider);
    final myVibes =
        auth is AuthAuthenticated ? auth.user.preferredVibes : const <Vibe>[];
    final match = vibeMatchPercent(myVibes, theirVibes);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileHeader(
          displayName: data.displayName,
          avatarUrl: data.avatarUrl,
          bio: data.bio,
          friends: data.friendsCount,
          checkins: data.checkinsCount,
          points: data.points,
          status: data.status,
          topVibes: data.preferredVibes, // он сам берёт .take(3)
          pointsExtra: const SizedBox.shrink(),
          action: FriendshipButton(
            userId: data.id,
            status: data.friendshipStatus,
            friendshipId: data.friendshipId,
          ),
        ),
        if (theirVibes.isNotEmpty) ...[
          const SizedBox(height: 24), // space-y-6
          _VibesSection(match: match, theirVibes: theirVibes),
        ],
      ],
    );
  }
}

/// Секция вайбов: rounded-2xl border bg-card p-5, space-y-4.
class _VibesSection extends StatelessWidget {
  const _VibesSection({required this.match, required this.theirVibes});

  final int? match;
  final List<Vibe> theirVibes;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20), // p-5
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (match != null)
            Row(
              children: [
                VibeMatchRing(value: match!),
                const SizedBox(width: 16), // gap-4
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _MonoLabel('Совпадение вайбов'),
                    const SizedBox(height: 2), // space-y-0.5
                    Text(
                      matchPhrase(match!),
                      style: const TextStyle(
                        fontSize: 14, // text-sm
                        fontWeight: FontWeight.w500, // font-medium
                        color: AppColors.foreground,
                      ),
                    ),
                  ],
                ),
              ],
            )
          else
            const _MonoLabel('Вайбы'),
          const SizedBox(height: 16), // space-y-4
          Wrap(
            spacing: 8, // gap-2
            runSpacing: 8,
            children: [for (final v in theirVibes) VibeBadge(vibe: v)],
          ),
        ],
      ),
    );
  }
}

/// `.text-mono-label`: mono, uppercase, ls .08em, textMute. В users/[id] класс
/// БЕЗ text-xs → наследует базовый ~16px (ls .08em @16 = 1.28), а не 12px.
class _MonoLabel extends StatelessWidget {
  const _MonoLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontFamily: 'monospace',
        fontSize: 16, // наследует базовый размер (web .text-mono-label без text-xs)
        letterSpacing: 1.28, // .08em @ 16px
        color: AppColors.textMute,
      ),
    );
  }
}

/// SVG-кольцо прогресса (порт VibeMatchRing): size 72, stroke 7, старт сверху.
class VibeMatchRing extends StatelessWidget {
  const VibeMatchRing({super.key, required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    const size = 72.0;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(value: value),
        child: Center(
          child: Text(
            '$value%',
            style: const TextStyle(
              fontSize: 14, // text-sm
              fontWeight: FontWeight.w600, // font-semibold
              fontFeatures: [FontFeature.tabularFigures()], // tabular-nums
              color: AppColors.foreground,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.value});

  final int value;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 7.0;
    final r = (size.width - stroke) / 2; // (72-7)/2 = 32.5
    final center = Offset(size.width / 2, size.height / 2);

    // Фон-кольцо: primary @18%.
    final bg = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = AppColors.primary.withValues(alpha: 0.18);
    canvas.drawCircle(center, r, bg);

    // Прогресс: primary, round cap, старт сверху (-90°), по часовой.
    final fg = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = AppColors.primary;

    const startAngle = -90.0 * 3.141592653589793 / 180.0; // -π/2
    final sweep = (value / 100) * 2 * 3.141592653589793;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: r),
      startAngle,
      sweep,
      false,
      fg,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.value != value;
}

/// loading.tsx: space-y-6 → h-48 rounded-2xl + h-10 w-40 rounded-lg +
/// space-y-3(2× h-24 rounded-xl). Повторяем полный состав.
class _ProfileSkeleton extends StatelessWidget {
  const _ProfileSkeleton();

  Widget _box(double height, {double? width, required double radius}) =>
      Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(radius),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _box(192, radius: AppRadius.xl2), // h-48 rounded-2xl
        const SizedBox(height: 24), // space-y-6
        _box(40, width: 160, radius: AppRadius.lg), // h-10 w-40 rounded-lg
        const SizedBox(height: 24), // space-y-6
        _box(96, radius: AppRadius.xl), // h-24 rounded-xl
        const SizedBox(height: 12), // space-y-3
        _box(96, radius: AppRadius.xl), // h-24 rounded-xl
      ],
    );
  }
}

/// error.tsx: заголовок + пояснение + «Повторить» / «К друзьям» (без Sentry).
class _ProfileError extends ConsumerWidget {
  const _ProfileError({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 64), // web py-16
      child: Column(
        children: [
          const Text(
            'Не удалось загрузить профиль',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20, // text-xl
              fontWeight: FontWeight.w600,
              color: AppColors.foreground,
            ),
          ),
          const SizedBox(height: 16), // gap-4
          const Text(
            'Пользователь не найден или у тебя нет к нему доступа.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: () => ref.invalidate(userProfileProvider(id)),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 48),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                child: const Text('Повторить'),
              ),
              const SizedBox(width: 8), // gap-2
              FilledButton(
                onPressed: () => context.go('/friends'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 48),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                child: const Text('К друзьям'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
