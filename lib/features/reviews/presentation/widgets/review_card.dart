// lib/features/reviews/presentation/widgets/review_card.dart
//
// Порт ../frontend/src/features/reviews/components/review-card.tsx.
// Карточка отзыва: rounded-2xl border bg-card/40 p-4, space-y-3.
//   header: аватар sm + имя (ссылка на профиль) + дата (mono-label) | меню «…»
//           (только для своего отзыва при canInteract): Редактировать / Удалить;
//   рейтинг-звёзды (5×Star size-4, заполненные — ratingStar, пустые — textDim/40);
//   текст (pre-wrap, если непустой);
//   фото (если photo_url — показываем существующее через Image.network);
//   footer: кнопка лайка (Heart, rose при is_liked) + счётчик (tabular-nums).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/network/api_error.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/brand/user_avatar.dart';
import '../../application/reviews_controllers.dart';
import '../../data/review_models.dart';

/// Короткая дата на русском (порт formatDate: «5 июн» / «5 июн 2024»).
String _formatReviewDate(String iso) {
  final dt = DateTime.tryParse(iso)?.toLocal();
  if (dt == null) return '';
  const months = [
    'янв', 'фев', 'мар', 'апр', 'мая', 'июн',
    'июл', 'авг', 'сен', 'окт', 'ноя', 'дек',
  ];
  final month = months[dt.month - 1];
  final base = '${dt.day} $month';
  // Год показываем только если он отличается от текущего (как в оригинале).
  return dt.year == DateTime.now().year ? base : '$base ${dt.year}';
}

class ReviewCard extends ConsumerWidget {
  const ReviewCard({
    super.key,
    required this.review,
    required this.placeId,
    required this.canInteract,
    this.onEdit,
  });

  final Review review;
  final int placeId;
  final bool canInteract;
  final ValueChanged<Review>? onEdit;

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Удалить отзыв?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.destructive,
            ),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(reviewsActionsProvider(placeId).notifier).delete(review.id);
      if (context.mounted) showSuccessToast(context, 'Отзыв удалён');
    } catch (e) {
      if (context.mounted) showErrorToast(context, describeApiError(e));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showMenu = review.isMine && canInteract;

    return Container(
      padding: const EdgeInsets.all(16), // p-4
      decoration: BoxDecoration(
        // bg-card/40.
        color: AppColors.surface.withValues(alpha: 0.40),
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header — items-start justify-between gap-3
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => context.push('/users/${review.user.id}'),
                      child: UserAvatar(
                        src: review.user.avatarUrl,
                        name: review.user.publicName,
                        size: 32, // sm = size-8
                      ),
                    ),
                    const SizedBox(width: 12), // gap-3
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () =>
                                context.push('/users/${review.user.id}'),
                            child: Text(
                              review.user.publicName,
                              style: const TextStyle(
                                fontSize: 14, // text-sm
                                fontWeight: FontWeight.w500,
                                color: AppColors.foreground,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          // text-mono-label text-muted-foreground.
                          Text(
                            _formatReviewDate(review.createdAt).toUpperCase(),
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                              letterSpacing: 0.96, // .08em @ 12px
                              color: AppColors.textDim,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (showMenu)
                PopupMenuButton<String>(
                  icon: const Icon(LucideIcons.ellipsisVertical, size: 16),
                  color: AppColors.popover,
                  padding: EdgeInsets.zero,
                  onSelected: (v) {
                    if (v == 'edit') {
                      onEdit?.call(review);
                    } else if (v == 'delete') {
                      _confirmDelete(context, ref);
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(LucideIcons.pencil, size: 16),
                          SizedBox(width: 8),
                          Text('Редактировать'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.trash2,
                            size: 16,
                            color: AppColors.destructive,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Удалить',
                            style: TextStyle(color: AppColors.destructive),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),

          const SizedBox(height: 12), // space-y-3
          // рейтинг-звёзды — gap-0.5
          Semantics(
            label: '${review.rating} из 5',
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < 5; i++) ...[
                  if (i > 0) const SizedBox(width: 2), // gap-0.5
                  Icon(
                    LucideIcons.star,
                    size: 16, // size-4
                    color: i < review.rating
                        ? AppColors.ratingStar
                        : AppColors.textDim.withValues(alpha: 0.40),
                  ),
                ],
              ],
            ),
          ),

          if (review.text.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              review.text,
              style: const TextStyle(
                fontSize: 14, // text-sm
                height: 1.625, // leading-relaxed
                color: AppColors.foreground,
              ),
            ),
          ],

          // Фото: ВЫБОР нового заблокирован (нет media-пайплайна), но показ
          // существующего photo_url разрешён. relative h-48 rounded-xl.
          if (review.photoUrl != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-xl = 24
              child: SizedBox(
                height: 192, // h-48
                width: double.infinity,
                child: Image.network(
                  review.photoUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const ColoredBox(color: AppColors.surfaceHi),
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),
          // footer — gap-2 pt-1, кнопка лайка
          Padding(
            padding: const EdgeInsets.only(top: 4), // pt-1
            child: _LikeButton(
              review: review,
              placeId: placeId,
              enabled: canInteract,
            ),
          ),
        ],
      ),
    );
  }
}

/// Кнопка лайка: Heart size-4 (rose при is_liked, иначе textDim) + счётчик.
/// disabled если !canInteract. Веб hover→foreground → на мобайле pressed-scale
/// (как звёзды формы, _StarButton).
class _LikeButton extends ConsumerStatefulWidget {
  const _LikeButton({
    required this.review,
    required this.placeId,
    required this.enabled,
  });

  final Review review;
  final int placeId;
  final bool enabled;

  @override
  ConsumerState<_LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends ConsumerState<_LikeButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final review = widget.review;
    final color = review.isLiked ? AppColors.rose : AppColors.textDim;

    return Opacity(
      opacity: widget.enabled ? 1 : 0.5, // disabled:opacity-50
      child: GestureDetector(
        onTapDown: widget.enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: widget.enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.enabled
            ? () => ref
                .read(reviewsActionsProvider(widget.placeId).notifier)
                .toggleLike(review.id, isLiked: review.isLiked)
            : null,
        behavior: HitTestBehavior.opaque,
        child: Semantics(
          button: true,
          label: review.isLiked ? 'Убрать лайк' : 'Поставить лайк',
          child: AnimatedScale(
            scale: _pressed ? 1.1 : 1.0,
            duration: const Duration(milliseconds: 120),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.heart, size: 16, color: color), // size-4
                const SizedBox(width: 6), // gap-1.5
                Text(
                  '${review.likesCount}',
                  style: TextStyle(
                    fontSize: 14, // text-sm
                    color: color,
                    fontFeatures: const [FontFeature.tabularFigures()],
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
