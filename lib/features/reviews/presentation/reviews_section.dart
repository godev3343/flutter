// lib/features/reviews/presentation/reviews_section.dart
//
// Порт ../frontend/src/features/reviews/components/reviews-section.tsx.
// Секция отзывов места: заголовок «Отзывы (N)» + кнопка (Оставить отзыв /
// Мой отзыв), список ReviewCard, «Показать ещё», состояния loading/error/empty.
// Авторизация: интеракции (создание/правка/лайк) требуют залогиненного юзера
// (canInteract); аноним — только чтение.
//
// NB: секция пока нигде не хостится (PlaceSheet — фича map, пропущена) —
// виджет готов к встройке, роут не добавляем.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/application/auth_controller.dart';
import '../application/reviews_controllers.dart';
import '../data/review_models.dart';
import 'widgets/review_card.dart';
import 'widgets/review_form_sheet.dart';

class ReviewsSection extends ConsumerWidget {
  const ReviewsSection({super.key, required this.placeId});

  final int placeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(placeReviewsProvider(placeId));
    final canInteract = ref.watch(authControllerProvider) is AuthAuthenticated;

    return async.when(
      loading: () => const _ReviewsSkeleton(),
      error: (_, _) => const Padding(
        padding: EdgeInsets.symmetric(vertical: 16), // py-4
        child: Text(
          'Не удалось загрузить отзывы',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
        ),
      ),
      data: (state) => _ReviewsBody(
        placeId: placeId,
        state: state,
        canInteract: canInteract,
      ),
    );
  }
}

class _ReviewsBody extends ConsumerWidget {
  const _ReviewsBody({
    required this.placeId,
    required this.state,
    required this.canInteract,
  });

  final int placeId;
  final PlaceReviewsState state;
  final bool canInteract;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reviews = state.items;
    final total = state.count;
    Review? myReview;
    for (final r in reviews) {
      if (r.isMine) {
        myReview = r;
        break;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // header — items-center justify-between
        Row(
          children: [
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 18, // text-lg
                    fontWeight: FontWeight.w600,
                    color: AppColors.foreground,
                  ),
                  children: [
                    const TextSpan(text: 'Отзывы'),
                    if (total > 0)
                      TextSpan(
                        text: ' ($total)',
                        style: const TextStyle(color: AppColors.mutedForeground),
                      ),
                  ],
                ),
              ),
            ),
            if (canInteract)
              myReview != null
                  ? _HeaderButton(
                      label: 'Мой отзыв',
                      primary: false,
                      onPressed: () => showReviewFormSheet(
                        context,
                        placeId: placeId,
                        editing: myReview,
                      ),
                    )
                  : _HeaderButton(
                      label: 'Оставить отзыв',
                      primary: true,
                      onPressed: () =>
                          showReviewFormSheet(context, placeId: placeId),
                    ),
          ],
        ),
        const SizedBox(height: 16), // space-y-4

        // тело: empty | список
        if (reviews.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24), // py-6
            child: Text(
              'Пока нет отзывов. Будьте первым.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
            ),
          )
        else
          for (var i = 0; i < reviews.length; i++) ...[
            if (i > 0) const SizedBox(height: 12), // space-y-3
            ReviewCard(
              review: reviews[i],
              placeId: placeId,
              canInteract: canInteract,
              onEdit: (r) => showReviewFormSheet(
                context,
                placeId: placeId,
                editing: r,
              ),
            ),
          ],

        // «Показать ещё»
        if (state.hasMore) ...[
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: state.isFetchingNext
                  ? null
                  : () => ref
                      .read(placeReviewsProvider(placeId).notifier)
                      .fetchNext(),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.foreground,
                minimumSize: const Size.fromHeight(48), // a11y ≥48
              ),
              child: Text(state.isFetchingNext ? 'Загрузка...' : 'Показать ещё'),
            ),
          ),
        ],
      ],
    );
  }
}

/// Компактная кнопка шапки (size="sm"): primary «Оставить отзыв» /
/// secondary «Мой отзыв», иконка Star size-4 mr-1.5.
class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.label,
    required this.primary,
    required this.onPressed,
  });

  final String label;
  final bool primary;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(
        primary ? AppColors.primary : AppColors.surfaceHi,
      ),
      foregroundColor: WidgetStatePropertyAll(
        primary ? AppColors.primaryForeground : AppColors.foreground,
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      minimumSize: const WidgetStatePropertyAll(Size.zero),
      // a11y: padded даёт ≥48 touch-target, sm-визуал кнопки сохраняется.
      tapTargetSize: MaterialTapTargetSize.padded,
      textStyle: const WidgetStatePropertyAll(
        TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
      ),
    );

    return TextButton.icon(
      onPressed: onPressed,
      style: style,
      icon: const Icon(LucideIcons.star, size: 16), // size-4
      label: Text(label),
    );
  }
}

/// loading-скелетоны: заголовок (h-6 w-32) + 2× карточки (h-28 rounded-2xl).
class _ReviewsSkeleton extends StatelessWidget {
  const _ReviewsSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _SkeletonBox(height: 24, width: 128, radius: AppRadius.sm), // h-6 w-32
        SizedBox(height: 12), // space-y-3
        _SkeletonBox(height: 112, radius: AppRadius.xl2), // h-28 rounded-2xl
        SizedBox(height: 12),
        _SkeletonBox(height: 112, radius: AppRadius.xl2),
      ],
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({required this.height, this.width, required this.radius});

  final double height;
  final double? width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
