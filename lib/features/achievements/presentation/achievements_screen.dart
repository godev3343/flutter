// lib/features/achievements/presentation/achievements_screen.dart
//
// Порт ../frontend/src/app/(app)/profile/achievements/page.tsx
// + components/achievements-grid.tsx.
// container max-w-2xl space-y-6 p-4 (БЕЗ pb-28):
//   1. ссылка «← Назад в профиль» → /profile;
//   2. шапка: h1 «Достижения» (30/700) + подзаголовок (получено N из M / «Бейджи
//      за активность»);
//   3. грид (на мобайле 1 колонка, gap-3): loading → 5 скелетонов h-44, error →
//      карточка с «Повторить» (invalidate), success → колонка AchievementCard.
// Карточки НЕ кликабельны.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../application/achievements_controller.dart';
import '../data/achievement_models.dart';
import 'widgets/achievement_card.dart';

class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncAchievements = ref.watch(achievementsProvider);

    // Для подзаголовка: счётчики берём из загруженных данных (как в page.tsx,
    // где unlockedCount/totalCount = 0 пока data undefined).
    final data =
        asyncAchievements.valueOrNull ?? const <AchievementWithStatus>[];
    final unlockedCount = data.where((a) => a.unlockedAt != null).length;
    final totalCount = data.length;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        // max-w-2xl mx-auto — на планшете не растягиваем.
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 672), // max-w-2xl
            child: ListView(
              // space-y-6 p-4 (БЕЗ pb-28)
              padding: const EdgeInsets.all(16), // p-4
              children: [
                // ← Назад в профиль (text-sm text-muted-foreground)
                GestureDetector(
                  onTap: () => context.go('/profile'),
                  behavior: HitTestBehavior.opaque,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        LucideIcons.arrowLeft,
                        size: 16,
                        color: AppColors.textDim,
                      ),
                      SizedBox(width: 4), // gap-1
                      Text(
                        'Назад в профиль',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textDim,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24), // space-y-6
                // Шапка
                const Text(
                  'Достижения',
                  style: TextStyle(
                    fontSize: 30, // text-3xl
                    fontWeight: FontWeight.w700, // font-bold
                    height: 1.05, // leading-[1.05]
                  ),
                ),
                const SizedBox(height: 4), // mt-1
                Text(
                  totalCount > 0
                      ? 'Получено $unlockedCount из $totalCount — бейджи не сгорают между сезонами'
                      : 'Бейджи за активность',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textDim,
                  ),
                ),

                const SizedBox(height: 24), // space-y-6
                // Грид (на мобайле 1 колонка, gap-3)
                asyncAchievements.when(
                  loading: () => const _AchievementsSkeleton(),
                  error: (error, _) => _AchievementsError(
                    message: error.toString(),
                    onRetry: () => ref.invalidate(achievementsProvider),
                  ),
                  data: (items) => Column(
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        if (i > 0) const SizedBox(height: 12), // gap-3
                        AchievementCard(item: items[i]),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// loading: 5 скелетонов h-44 rounded-2xl в колонке gap-3.
class _AchievementsSkeleton extends StatelessWidget {
  const _AchievementsSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < 5; i++) ...[
          if (i > 0) const SizedBox(height: 12), // gap-3
          Container(
            height: 176, // h-44
            decoration: BoxDecoration(
              color: AppColors.surfaceHi,
              borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl
            ),
          ),
        ],
      ],
    );
  }
}

/// error: rounded-xl border bg-card p-6 text-center + «Повторить».
class _AchievementsError extends StatelessWidget {
  const _AchievementsError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24), // p-6
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-xl = 24
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Не удалось загрузить достижения.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textDim),
          ),
          const SizedBox(height: 4), // mt-1
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: AppColors.textDim),
          ),
          const SizedBox(height: 16), // mt-4
          // Button variant="outline" size="sm"
          OutlinedButton(
            onPressed: onRetry,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 36), // size="sm"
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            child: const Text('Повторить'),
          ),
        ],
      ),
    );
  }
}
