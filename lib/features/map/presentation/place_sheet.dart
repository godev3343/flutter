// lib/features/map/presentation/place_sheet.dart
//
// Порт ../frontend/src/features/map/components/place-sheet.tsx.
// Карточка места: cover-фото (full-bleed) → вайб-чипы (вес = прозрачность) →
// название → категория/адрес/часы → описание → дистанция + кнопка чек-ина →
// секция отзывов (переиспользуем ReviewsSection). Геопозицию запрашиваем на
// открытии, чтобы показать расстояние и разблокировать чек-ин при ≤100 м.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../checkins/presentation/checkin_sheet.dart';
import '../../reviews/presentation/reviews_section.dart';
import '../application/place_detail_controller.dart';
import '../application/user_location_controller.dart';
import '../data/place_models.dart';
import 'package:go_app/features/map/lib/distance.dart';

/// Открывает карточку места [placeId] как модальный bottom sheet.
Future<void> showPlaceSheet(BuildContext context, String placeId) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    builder: (_) => _PlaceSheet(placeId: placeId),
  );
}

class _PlaceSheet extends ConsumerStatefulWidget {
  const _PlaceSheet({required this.placeId});

  final String placeId;

  @override
  ConsumerState<_PlaceSheet> createState() => _PlaceSheetState();
}

class _PlaceSheetState extends ConsumerState<_PlaceSheet> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(userLocationControllerProvider.notifier).request();
    });
  }

  double? _distance(PlaceDetail place, UserLocationState loc) {
    if (!loc.hasCoords) return null;
    return haversineMeters(
      lat1: loc.lat!,
      lng1: loc.lng!,
      lat2: place.location.lat,
      lng2: place.location.lng,
    );
  }

  String _distanceLabel(double? distance) {
    if (distance == null) return 'Локация не определена';
    if (distance < 1000) return '${distance.round()} м';
    return '${(distance / 1000).toStringAsFixed(1)} км';
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(placeDetailProvider(widget.placeId));
    final loc = ref.watch(userLocationControllerProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return async.when(
          loading: () => const _Loading(),
          error: (_, _) => const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Text(
              'Не удалось загрузить место. Попробуйте ещё раз.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
            ),
          ),
          data: (place) {
            final distance = _distance(place, loc);
            final canCheckin =
                distance != null && distance <= kCheckinRadiusMeters;

            return ListView(
              controller: scrollController,
              padding: EdgeInsets.zero,
              children: [
                if (place.photos.isNotEmpty)
                  _Cover(url: place.photos.first.feedUrl ??
                      place.photos.first.url),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _VibeChips(place: place),
                      const SizedBox(height: 12),
                      Text(
                        place.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: AppColors.foreground,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _Meta(place: place),
                      if (place.description != null &&
                          place.description!.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Text(
                          place.description!,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: AppColors.foreground,
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      Text(
                        _distanceLabel(distance),
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textMute,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: canCheckin
                              ? () => showCheckinSheet(context, place)
                              : null,
                          child: Text(
                            canCheckin
                                ? 'Чек-ин'
                                : 'Подойдите ближе для чек-ина',
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ReviewsSection(placeId: int.parse(place.id)),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 192, // h-48
      width: double.infinity,
      child: Image.network(
        url,
        fit: BoxFit.cover,
        alignment: const Alignment(0, -0.4), // object-position center 30%
        errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.surfaceHi),
      ),
    );
  }
}

/// Вайб-чипы: прозрачность = 0.4 + weight*0.6 (как в вебе). Без вайбов — primary.
class _VibeChips extends StatelessWidget {
  const _VibeChips({required this.place});
  final PlaceDetail place;

  @override
  Widget build(BuildContext context) {
    final chips = place.vibes.isNotEmpty
        ? place.vibes
            .map((v) => _chip(v.vibe.label, v.vibe.color, 0.4 + v.weight * 0.6))
            .toList()
        : [_chip(place.primaryVibe.label, place.primaryVibe.color, 1)];

    return Wrap(spacing: 8, runSpacing: 8, children: chips);
  }

  Widget _chip(String label, Color color, double opacity) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: opacity.clamp(0, 1)),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.background,
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.place});
  final PlaceDetail place;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[
      if (place.category != null && place.category!.isNotEmpty)
        _row(LucideIcons.tag, place.category!),
      if (place.address != null && place.address!.isNotEmpty)
        _row(LucideIcons.mapPin, place.address!),
      if (place.hours != null && place.hours!.isNotEmpty)
        _row(LucideIcons.clock, place.hours!),
    ];
    if (rows.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final r in rows) ...[r, const SizedBox(height: 4)],
      ],
    );
  }

  Widget _row(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 14, color: AppColors.mutedForeground),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.mutedForeground,
            ),
          ),
        ),
      ],
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}
