// lib/features/ai/presentation/widgets/recommendation_card.dart
//
// Порт ../frontend/src/features/ai/components/recommendation-card.tsx.
// Тянет деталь места по place_id (placeDetail-провайдер): фото-обложка, название,
// цветная точка вайба (vibe_match от AI либо primary места), блок reasoning с
// иконкой Sparkles, кнопка «Открыть на карте» (закрывает AI-лист → PlaceSheet).
// loading → скелетон; ошибка/нет места → пусто (AI мог сослаться на удалённое).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../map/application/place_detail_controller.dart';
import '../../../map/presentation/place_sheet.dart';
import '../../data/ai_models.dart';

class RecommendationCard extends ConsumerWidget {
  const RecommendationCard({super.key, required this.recommendation});

  final AiRecommendation recommendation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(placeDetailProvider(recommendation.placeId));

    return async.when(
      loading: () => const _Skeleton(),
      error: (_, _) => const SizedBox.shrink(),
      data: (place) {
        final photo =
            place.photos.isNotEmpty ? place.photos.first : null;
        final vibeColor =
            (recommendation.vibeMatch ?? place.primaryVibe).color;

        return Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-2xl
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (photo != null)
                SizedBox(
                  height: 128, // h-32
                  width: double.infinity,
                  child: Image.network(
                    photo.feedUrl ?? photo.url,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        const ColoredBox(color: AppColors.surfaceHi),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            place.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.foreground,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: vibeColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Блок reasoning — рамка primary/30, фон primary/5.
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.30),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(LucideIcons.sparkles,
                              size: 16, color: AppColors.primary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              recommendation.reasoning,
                              style: const TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                color: AppColors.foreground,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.tonalIcon(
                        onPressed: () {
                          // Закрываем AI-лист, затем открываем карточку места.
                          Navigator.of(context).pop();
                          showPlaceSheet(context, place.id);
                        },
                        icon: const Icon(LucideIcons.mapPin, size: 16),
                        label: const Text('Открыть на карте'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    Widget box(double h, double w) => Container(
          height: h,
          width: w,
          decoration: BoxDecoration(
            color: AppColors.surfaceHi,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        );
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          box(128, double.infinity),
          const SizedBox(height: 12),
          box(20, 160),
          const SizedBox(height: 12),
          box(48, double.infinity),
        ],
      ),
    );
  }
}
