// lib/features/friends/presentation/widgets/friends_list.dart
//
// Порт ../frontend/src/features/friends/components/friends-list.tsx.
// Состояния: pending → 4 скелетона (h-16 rounded-lg), error → текст destructive,
// empty → emptyText (text-muted-foreground), данные → space-y-2 список карточек.
// Инфинит-догрузка: IntersectionObserver (rootMargin 200px) → fetchNext.
// Здесь список не скроллится сам (вложен в общий ListView экрана) — догрузку
// дёргает родительский скролл-листенер экрана через onReachEnd-провайдер.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../application/friends_controllers.dart';
import '../../data/friends_models.dart';
import 'user_card.dart';

/// Рендерит список из любого инфинит-контроллера друзей.
/// [actionBuilder] строит правый action для карточки (кнопки по статусу).
class FriendsList extends ConsumerWidget {
  const FriendsList({
    super.key,
    required this.state,
    required this.emptyText,
    required this.actionBuilder,
  });

  final AsyncValue<FriendsListState> state;
  final String emptyText;
  final Widget Function(Friendship item) actionBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return state.when(
      loading: () => Column(
        children: List.generate(
          4,
          (i) => Padding(
            padding: EdgeInsets.only(bottom: i == 3 ? 0 : 8), // space-y-2
            child: const _SkeletonRow(),
          ),
        ),
      ),
      error: (_, _) => const Text(
        'Не удалось загрузить список. Попробуйте обновить страницу.',
        style: TextStyle(fontSize: 14, color: AppColors.destructive), // text-sm
      ),
      data: (data) {
        if (data.items.isEmpty) {
          return Text(
            emptyText,
            style: const TextStyle(
              fontSize: 14, // text-sm
              color: AppColors.mutedForeground,
            ),
          );
        }
        return Column(
          children: [
            for (final item in data.items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8), // space-y-2
                child: UserCard(
                  user: item.user,
                  action: actionBuilder(item),
                ),
              ),
            if (data.isFetchingNext) const _SkeletonRow(),
          ],
        );
      },
    );
  }
}

/// Skeleton h-16 w-full rounded-lg.
class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64, // h-16
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
    );
  }
}
