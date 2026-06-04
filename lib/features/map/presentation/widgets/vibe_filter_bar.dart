// lib/features/map/presentation/widgets/vibe_filter_bar.dart
//
// Порт ../frontend/src/features/map/components/vibe-filter-bar.tsx.
// Плавающая горизонтальная лента чипов-вайбов поверх карты (вверху). Тап —
// toggle фильтра (пустой набор = «все»). Активный чип подсвечен цветом вайба.
// «События» из веба здесь нет — оверлей событий на карте не в скоупе мобилы.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../application/map_places_controller.dart';
import '../../application/vibe_filter_controller.dart';

class VibeFilterBar extends ConsumerWidget {
  const VibeFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(vibeFilterProvider);
    final showEvents = ref.watch(showEventsProvider);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(color: AppColors.shadowFloat, blurRadius: 16),
        ],
      ),
      padding: const EdgeInsets.all(6), // p-1.5
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final vibe in Vibe.values) ...[
              _Chip(
                label: vibe.label,
                color: vibe.color,
                active: selected.contains(vibe),
                onTap: () =>
                    ref.read(vibeFilterProvider.notifier).toggle(vibe),
              ),
              const SizedBox(width: 8),
            ],
            // Разделитель + тумблер «События» (порт VibeFilterBar из веба).
            Container(
              width: 1,
              height: 24,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              color: AppColors.border,
            ),
            _Chip(
              label: 'События',
              color: AppColors.primary,
              icon: LucideIcons.calendar,
              active: showEvents,
              onTap: () => ref.read(showEventsProvider.notifier).toggle(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.color,
    required this.active,
    required this.onTap,
    this.icon,
  });

  final String label;
  final Color color;
  final bool active;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final fg = active ? AppColors.background : AppColors.foreground;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? color : AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: Border.all(
            color: active ? color : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
