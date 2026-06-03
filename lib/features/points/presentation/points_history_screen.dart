// lib/features/points/presentation/points_history_screen.dart
//
// Порт ../frontend/src/app/(app)/profile/points/page.tsx + components/
// points-history-list.tsx. Экран истории поинтов:
//   ← Назад в профиль · шапка (h1 «Поинты» + подзаголовок + PointsBadge) ·
//   список PointsRow с курсорной пагинацией («Загрузить ещё»).
// Контейнер max-w-2xl space-y-6 p-4. Строки НЕ кликабельны.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/brand/points_badge.dart';
import '../../auth/application/auth_controller.dart';
import '../application/points_controller.dart';
import 'widgets/points_row.dart';

class PointsHistoryScreen extends ConsumerWidget {
  const PointsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final history = ref.watch(pointsHistoryProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 672), // max-w-2xl
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 120), // p-4
              children: [
                // ← Назад в профиль (text-sm text-muted-foreground).
                _BackLink(onTap: () => context.go('/profile')),
                const SizedBox(height: 24), // space-y-6
                _Header(auth: auth),
                const SizedBox(height: 24), // space-y-6
                _Body(history: history, ref: ref),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BackLink extends StatelessWidget {
  const _BackLink({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.arrowLeft, size: 16, color: AppColors.textDim),
          SizedBox(width: 4), // gap-1
          Text(
            'Назад в профиль',
            style: TextStyle(
              fontSize: 14, // text-sm
              color: AppColors.textDim, // text-muted-foreground
            ),
          ),
        ],
      ),
    );
  }
}

/// Шапка: justify-between gap-4 — слева заголовок+подзаголовок, справа бейдж.
class _Header extends StatelessWidget {
  const _Header({required this.auth});
  final AuthState auth;

  @override
  Widget build(BuildContext context) {
    final auth = this.auth;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Поинты',
                style: TextStyle(
                  fontSize: 30, // text-3xl
                  fontWeight: FontWeight.bold, // font-bold
                  height: 1.05,
                  color: AppColors.foreground,
                ),
              ),
              SizedBox(height: 4), // mt-1
              Text(
                'Начисления за активность',
                style: TextStyle(
                  fontSize: 14, // text-sm
                  color: AppColors.textDim, // text-muted-foreground
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16), // gap-4
        // me грузится → Skeleton h-7 w-16 rounded-full; иначе PointsBadge.
        if (auth is AuthAuthenticated)
          PointsBadge(
            points: auth.user.points,
            variant: PointsBadgeVariant.gradient, // web: variant="gradient"
            animateChange: true,
          )
        else
          const _BadgeSkeleton(),
      ],
    );
  }
}

class _BadgeSkeleton extends StatelessWidget {
  const _BadgeSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28, // h-7
      width: 64, // w-16
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    );
  }
}

/// Тело: loading → 5 скелетонов; empty/error → карточка; success → список +
/// «Загрузить ещё». (Порт PointsHistoryList.)
class _Body extends StatelessWidget {
  const _Body({required this.history, required this.ref});
  final AsyncValue<PointsHistoryState> history;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return history.when(
      loading: () => const _ListSkeleton(),
      error: (err, _) => _ErrorCard(
        message: err.toString(),
        onRetry: () => ref.invalidate(pointsHistoryProvider),
      ),
      data: (state) {
        if (state.items.isEmpty) return const _EmptyCard();
        return _List(state: state, ref: ref);
      },
    );
  }
}

/// loading списка: 5 скелетонов h-16 rounded-xl (space-y-2).
class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < 5; i++) ...[
          if (i > 0) const SizedBox(height: 8), // space-y-2
          Container(
            height: 64, // h-16
            decoration: BoxDecoration(
              color: AppColors.surfaceHi,
              borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-xl
            ),
          ),
        ],
      ],
    );
  }
}

/// empty: карточка rounded-xl border bg-card p-8 text-center.
class _EmptyCard extends StatelessWidget {
  const _EmptyCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32), // p-8
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.border),
      ),
      child: const Text(
        'Поинтов пока нет. Сделайте первый чек-ин, чтобы получить +5.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 14, color: AppColors.textDim),
      ),
    );
  }
}

/// error: карточка rounded-xl border bg-card p-6 text-center + «Повторить».
class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24), // p-6
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Не удалось загрузить историю поинтов.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppColors.textDim),
          ),
          const SizedBox(height: 4), // mt-1
          Text(
            message.isEmpty ? 'Попробуйте позже' : message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: AppColors.textDim),
          ),
          const SizedBox(height: 16), // mt-4
          OutlinedButton(
            onPressed: onRetry,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 36), // size="sm" h-9
              padding: const EdgeInsets.symmetric(horizontal: 16),
              textStyle:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
            child: const Text('Повторить'),
          ),
        ],
      ),
    );
  }
}

/// success: список PointsRow (space-y-2) + опц. «Загрузить ещё».
class _List extends StatelessWidget {
  const _List({required this.state, required this.ref});
  final PointsHistoryState state;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < state.items.length; i++) ...[
          if (i > 0) const SizedBox(height: 8), // space-y-2
          PointsRow(tx: state.items[i]),
        ],
        if (state.hasMore) ...[
          const SizedBox(height: 8), // pt-2
          _LoadMoreButton(state: state, ref: ref),
        ],
      ],
    );
  }
}

/// «Загрузить ещё» (outline w-full), disabled + «Загрузка…» при isLoadingMore.
/// При ошибке догрузки — текст ошибки + «Повторить» (retryLoadMore), иначе
/// кнопка «залипает» (loadMore рано выходит при hasLoadMoreError).
class _LoadMoreButton extends StatelessWidget {
  const _LoadMoreButton({required this.state, required this.ref});
  final PointsHistoryState state;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final loading = state.isLoadingMore;
    final hasError = state.hasLoadMoreError;
    final notifier = ref.read(pointsHistoryProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (hasError) ...[
          const Text(
            'Не удалось загрузить.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppColors.destructive),
          ),
          const SizedBox(height: 8),
        ],
        SizedBox(
          width: double.infinity, // w-full
          child: OutlinedButton(
            onPressed: loading
                ? null
                : () => hasError ? notifier.retryLoadMore() : notifier.loadMore(),
            child: Text(
              loading
                  ? 'Загрузка…'
                  : hasError
                      ? 'Повторить'
                      : 'Загрузить ещё',
            ),
          ),
        ),
      ],
    );
  }
}
