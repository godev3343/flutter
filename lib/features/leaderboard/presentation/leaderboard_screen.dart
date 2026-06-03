// lib/features/leaderboard/presentation/leaderboard_screen.dart
//
// Порт ../frontend/src/app/(app)/leaderboard/page.tsx.
// container max-w-2xl space-y-6 p-4 pb-28:
//   ← Назад в профиль; h1 «Рейтинг» + подзаголовок; табы Все/Друзья;
//   список LeaderboardRowItem с кнопкой «Показать ещё» (offset-пагинация).
// Состояния: loading → 8 скелетонов; error → текст; empty → текст по табу.
// Pull-to-refresh поверх списка (инвалидирует провайдер активного таба).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/application/auth_controller.dart';
import '../application/leaderboard_controllers.dart';
import 'widgets/leaderboard_row.dart';

class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  // Локальный стейт выбранного таба: false → global, true → friends.
  bool _friends = false;

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authControllerProvider);
    final meId = auth is AuthAuthenticated ? auth.user.id : null;
    final state = ref.watch(leaderboardProvider(_friends));

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.primary,
          backgroundColor: AppColors.surface,
          onRefresh: () async {
            ref.invalidate(leaderboardProvider(_friends));
            await ref.read(leaderboardProvider(_friends).future);
          },
          // container max-w-2xl mx-auto — на планшете не растягиваем.
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 672), // max-w-2xl
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  16,
                  16,
                  16,
                  112,
                ), // p-4 pb-28
                children: [
                  const _BackLink(),
                  const SizedBox(height: 24), // space-y-6
                  const _Header(),
                  const SizedBox(height: 24), // space-y-6
                  _Tabs(
                    friends: _friends,
                    onChanged: (v) => setState(() => _friends = v),
                  ),
                  const SizedBox(height: 24), // space-y-6
                  _Body(state: state, friends: _friends, meId: meId),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// «← Назад в профиль» — text-sm textDim, ArrowLeft size-4 → /profile.
class _BackLink extends StatelessWidget {
  const _BackLink();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => context.go('/profile'),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.arrowLeft, size: 16, color: AppColors.textDim),
          SizedBox(width: 4), // gap-1
          Text(
            'Назад в профиль',
            style: TextStyle(fontSize: 14, color: AppColors.textDim),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Рейтинг',
          style: TextStyle(
            fontSize: 30, // text-3xl
            fontWeight: FontWeight.bold,
            height: 1.05, // leading-[1.05]
            letterSpacing: -0.6, // ls-.02em @ 30px
            color: AppColors.foreground,
          ),
        ),
        SizedBox(height: 4), // mt-1
        Text(
          'Кто активнее всех в городе',
          style: TextStyle(fontSize: 14, color: AppColors.textDim),
        ),
      ],
    );
  }
}

/// Грид 2 кол gap-1, rounded-lg border bg-card p-1. Активная кнопка h-9
/// rounded-md bg-secondary text-foreground; неактивная — text-mute.
class _Tabs extends StatelessWidget {
  const _Tabs({required this.friends, required this.onChanged});

  final bool friends;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4), // p-1
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg), // rounded-lg
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              label: 'Все',
              active: !friends,
              onTap: () => onChanged(false),
            ),
          ),
          const SizedBox(width: 4), // gap-1
          Expanded(
            child: _TabButton(
              label: 'Друзья',
              active: friends,
              onTap: () => onChanged(true),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 36, // h-9
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.surfaceHi : null, // bg-secondary
          borderRadius: BorderRadius.circular(AppRadius.md), // rounded-md
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14, // text-sm
            fontWeight: FontWeight.w500, // font-medium
            color: active ? AppColors.foreground : AppColors.textMute,
          ),
        ),
      ),
    );
  }
}

/// Тело таба: loading / error / empty / success.
class _Body extends ConsumerWidget {
  const _Body({required this.state, required this.friends, required this.meId});

  final AsyncValue<LeaderboardState> state;
  final bool friends;
  final int? meId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return state.when(
      loading: () => const _Skeletons(),
      error: (_, _) => const Text(
        'Не удалось загрузить рейтинг.',
        style: TextStyle(fontSize: 14, color: AppColors.destructive),
      ),
      data: (data) {
        if (data.items.isEmpty) {
          return Text(
            friends
                ? 'Добавьте друзей, чтобы соревноваться.'
                : 'Пока никого нет в рейтинге.',
            style: const TextStyle(fontSize: 14, color: AppColors.textDim),
          );
        }

        return Column(
          children: [
            for (var i = 0; i < data.items.length; i++) ...[
              if (i > 0) const SizedBox(height: 8), // space-y-2
              LeaderboardRowItem(
                row: data.items[i],
                isMe: meId != null && data.items[i].id == meId,
              ),
            ],
            if (data.hasMore) ...[
              const SizedBox(height: 8), // space-y-2
              _LoadMoreButton(
                friends: friends,
                isLoadingMore: data.isLoadingMore,
                hasLoadMoreError: data.hasLoadMoreError,
              ),
            ],
          ],
        );
      },
    );
  }
}

/// 8 скелетонов h-[58px] w-full rounded-lg, space-y-2.
class _Skeletons extends StatelessWidget {
  const _Skeletons();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < 8; i++) ...[
          if (i > 0) const SizedBox(height: 8), // space-y-2
          Container(
            height: 58,
            decoration: BoxDecoration(
              color: AppColors.surfaceHi,
              borderRadius: BorderRadius.circular(AppRadius.lg), // rounded-lg
            ),
          ),
        ],
      ],
    );
  }
}

/// «Показать ещё» — secondary, w-full. disabled + «Загрузка…» при isLoadingMore.
/// При ошибке догрузки — текст ошибки + «Повторить» (retryLoadMore), иначе
/// кнопка «залипает» (loadMore рано выходит при hasLoadMoreError).
class _LoadMoreButton extends ConsumerWidget {
  const _LoadMoreButton({
    required this.friends,
    required this.isLoadingMore,
    required this.hasLoadMoreError,
  });

  final bool friends;
  final bool isLoadingMore;
  final bool hasLoadMoreError;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(leaderboardProvider(friends).notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (hasLoadMoreError) ...[
          const Text(
            'Не удалось загрузить.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppColors.destructive),
          ),
          const SizedBox(height: 8),
        ],
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: isLoadingMore
                ? null
                : () => hasLoadMoreError
                      ? notifier.retryLoadMore()
                      : notifier.loadMore(),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.secondary, // variant="secondary"
              foregroundColor: AppColors.secondaryForeground,
              disabledBackgroundColor: AppColors.secondary.withValues(
                alpha: 0.6,
              ),
              disabledForegroundColor: AppColors.secondaryForeground.withValues(
                alpha: 0.6,
              ),
              minimumSize: const Size.fromHeight(40),
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
            ),
            child: Text(
              isLoadingMore
                  ? 'Загрузка…'
                  : hasLoadMoreError
                  ? 'Повторить'
                  : 'Показать ещё',
            ),
          ),
        ),
      ],
    );
  }
}
