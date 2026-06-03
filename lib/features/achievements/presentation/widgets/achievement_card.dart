// lib/features/achievements/presentation/widgets/achievement_card.dart
//
// Порт ../frontend/src/features/achievements/components/achievement-card.tsx.
// Карточка достижения: бинарное состояние locked/unlocked (без прогресс-бара).
// Контейнер relative flex-col gap-3 rounded-2xl border p-4; unlocked → bg-card,
// locked → bg-card/60. Угловой индикатор Check(unlocked)/Lock(locked). Иконка-круг
// size-14: bg-primary/15 (unlocked) / bg-muted (locked). Внутри — icon_url (32×32,
// locked → grayscale opacity-60) или fallback Trophy. Заголовок + описание; для
// unlocked — строка «Получено {дата}» (формат ru «3 июня 2026 г.»). НЕ кликабельна.
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/achievement_models.dart';

class AchievementCard extends StatelessWidget {
  const AchievementCard({super.key, required this.item});

  final AchievementWithStatus item;

  @override
  Widget build(BuildContext context) {
    final unlocked = item.unlockedAt != null;
    final achievement = item.achievement;

    return Container(
      // relative flex flex-col gap-3 rounded-2xl border p-4
      padding: const EdgeInsets.all(16), // p-4
      decoration: BoxDecoration(
        // bg-card / bg-card/60
        color: unlocked
            ? AppColors.card
            : AppColors.card.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _IconCircle(achievement: achievement, unlocked: unlocked),
              const SizedBox(height: 12), // gap-3

              // space-y-1: заголовок + описание
              Text(
                achievement.name,
                style: TextStyle(
                  fontWeight: FontWeight.w600, // font-semibold
                  height: 1.1, // leading-tight
                  color: unlocked ? AppColors.foreground : AppColors.textDim,
                ),
              ),
              const SizedBox(height: 4), // space-y-1
              Text(
                achievement.description,
                style: const TextStyle(
                  fontSize: 12, // text-xs
                  color: AppColors.textDim,
                ),
              ),

              if (unlocked) ...[
                const SizedBox(height: 12), // gap-3
                Text(
                  'Получено ${_formatRuDate(item.unlockedAt!)}',
                  style: const TextStyle(
                    fontSize: 12, // text-xs
                    color: AppColors.primary,
                  ),
                ),
              ],
            ],
          ),

          // Индикатор в углу: absolute right-3 top-3.
          Positioned(
            right: 0,
            top: 0,
            child: unlocked
                ? const Icon(
                    LucideIcons.check,
                    size: 20, // size-5
                    color: AppColors.primary,
                    // strokeWidth=3 в вебе → lucide-glyph во Flutter без
                    // регулировки обводки, оставляем штатную толщину.
                  )
                : const Icon(
                    LucideIcons.lock,
                    size: 16, // size-4
                    color: AppColors.textDim,
                  ),
          ),
        ],
      ),
    );
  }
}

/// Круг size-14 rounded-full с иконкой (icon_url или fallback Trophy).
class _IconCircle extends StatelessWidget {
  const _IconCircle({required this.achievement, required this.unlocked});

  final Achievement achievement;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56, // size-14
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        // bg-primary/15 / bg-muted
        color: unlocked
            ? AppColors.primary.withValues(alpha: 0.15)
            : AppColors.muted,
        borderRadius: BorderRadius.circular(AppRadius.full), // rounded-full
      ),
      child: achievement.iconUrl != null
          ? _AchievementImage(url: achievement.iconUrl!, unlocked: unlocked)
          : Icon(
              LucideIcons.trophy,
              size: 28, // size-7
              color: unlocked ? AppColors.primary : AppColors.textDim,
            ),
    );
  }
}

/// Иконка из icon_url 32×32. locked → grayscale + opacity 0.6
/// (next/image className "grayscale opacity-60").
class _AchievementImage extends StatelessWidget {
  const _AchievementImage({required this.url, required this.unlocked});

  final String url;
  final bool unlocked;

  // Матрица обесцвечивания (saturation 0) — luminance-веса как у CSS grayscale.
  static const List<double> _grayscale = <double>[
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0, 0, 0, 1, 0, //
  ];

  @override
  Widget build(BuildContext context) {
    final image = Image.network(
      url,
      width: 32, // size-8
      height: 32,
      fit: BoxFit.cover,
    );

    if (unlocked) return image;

    return Opacity(
      opacity: 0.6, // opacity-60
      child: ColorFiltered(
        colorFilter: const ColorFilter.matrix(_grayscale),
        child: image,
      ),
    );
  }
}

const List<String> _ruMonths = <String>[
  'января',
  'февраля',
  'марта',
  'апреля',
  'мая',
  'июня',
  'июля',
  'августа',
  'сентября',
  'октября',
  'ноября',
  'декабря',
];

/// toLocaleDateString("ru-RU", {day:"numeric",month:"long",year:"numeric"})
/// → «3 июня 2026 г.». Парсим ISO-дату из бэка (unlocked_at).
String _formatRuDate(String iso) {
  final date = DateTime.tryParse(iso)?.toLocal();
  if (date == null) return iso;
  return '${date.day} ${_ruMonths[date.month - 1]} ${date.year} г.';
}
