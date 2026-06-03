// lib/features/points/presentation/widgets/points_row.dart
//
// Порт строки истории поинтов (PointsRow из
// ../frontend/src/features/points/components/points-history-list.tsx).
// Контейнер flex items-center gap-3 rounded-xl border bg-card p-4.
// Круг иконки size-10 rounded-full: positive (delta>=0) → primary/15 + primary;
// negative → destructive/20 + destructive (унификация: в вебе хардкод
// bg-red-500/20 + text-red-300 вне палитры — здесь приводим к destructive).
// Строки НЕ кликабельны (hover на мобайле нет).
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/points_models.dart';
import '../../reason_meta.dart';

class PointsRow extends StatelessWidget {
  const PointsRow({super.key, required this.tx});

  final PointsTransaction tx;

  @override
  Widget build(BuildContext context) {
    final meta = getReasonMeta(tx.reason);
    final isPositive = tx.delta >= 0;

    // positive → primary; negative → destructive (см. шапку файла).
    final accent = isPositive ? AppColors.primary : AppColors.destructive;

    return Container(
      // rounded-xl border bg-card p-4
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-xl = 24
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Круг иконки: size-10 rounded-full, фон accent@15/20%.
          Container(
            width: 40, // size-10
            height: 40,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: isPositive ? 0.15 : 0.20),
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            alignment: Alignment.center,
            child: Icon(
              meta.icon,
              size: 20, // size-5
              color: accent,
            ),
          ),
          const SizedBox(width: 12), // gap-3
          // Текст: label (truncate font-medium) + относительная дата.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  meta.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis, // truncate
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500, // font-medium
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _relativeRu(tx.createdAt),
                  style: const TextStyle(
                    fontSize: 12, // text-xs
                    color: AppColors.textDim, // text-muted-foreground
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Дельта: text-base font-semibold tabular-nums.
          Semantics(
            label:
                '${isPositive ? 'плюс' : 'минус'} ${tx.delta.abs()} поинтов',
            child: Text(
              isPositive ? '+${tx.delta}' : '${tx.delta}',
              style: TextStyle(
                fontSize: 16, // text-base
                fontWeight: FontWeight.w600, // font-semibold
                fontFeatures: const [FontFeature.tabularFigures()],
                color: accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Относительная дата по-русски с суффиксом (≈ formatDistanceToNow
/// {addSuffix:true, locale: ru} из date-fns). timeago в pubspec нет, поэтому
/// ручной форматтер: «только что», «5 минут назад», «2 часа назад», «3 дня назад»…
String _relativeRu(String iso) {
  final dt = DateTime.tryParse(iso);
  if (dt == null) return '';
  final diff = DateTime.now().difference(dt);
  final s = diff.inSeconds;

  if (s < 0) return 'только что'; // защита от рассинхрона часов
  if (s < 45) return 'только что';
  if (s < 90) return 'минуту назад';

  final m = diff.inMinutes;
  if (m < 45) return '$m ${_plural(m, 'минуту', 'минуты', 'минут')} назад';
  if (m < 90) return 'час назад';

  final h = diff.inHours;
  if (h < 24) return '$h ${_plural(h, 'час', 'часа', 'часов')} назад';
  if (h < 42) return 'день назад';

  final d = diff.inDays;
  if (d < 30) return '$d ${_plural(d, 'день', 'дня', 'дней')} назад';

  if (d < 45) return 'месяц назад';
  if (d < 365) {
    final months = (d / 30).round();
    return '$months ${_plural(months, 'месяц', 'месяца', 'месяцев')} назад';
  }

  final years = (d / 365).round();
  return '$years ${_plural(years, 'год', 'года', 'лет')} назад';
}

/// Русское склонение по числу: (1 → one, 2..4 → few, иначе → many).
String _plural(int n, String one, String few, String many) {
  final mod10 = n % 10;
  final mod100 = n % 100;
  if (mod10 == 1 && mod100 != 11) return one;
  if (mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14)) return few;
  return many;
}
