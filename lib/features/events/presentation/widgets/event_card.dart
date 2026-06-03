// lib/features/events/presentation/widgets/event_card.dart
//
// Карточка события. Порт ../frontend/src/features/events/components/event-card.tsx.
//   Link → InkWell (context.push('/events/:id')).
//   обычная: border bg-card rounded-2xl(32); featured: rounded-3xl, ring,
//     + двойной radial-gradient vibe-цветов на контент-блоке.
//   cover 16:9 (фото или плейсхолдер с Calendar size-12); price-бейдж;
//   заголовок line-clamp-2; vibe-бейджи (до 3); дата/место/участники.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/brand/mono_label.dart';
import '../../data/event_models.dart';
import '../event_date_format.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, this.featured = false});

  final EventMarker event;

  /// Featured-стиль: двойной radial-gradient vibe-цветов на контент-блоке.
  /// Hero-карточка в списке (первая при total ≥ 3).
  final bool featured;

  @override
  Widget build(BuildContext context) {
    final dateLabel = formatEventCardDate(event.startsAt);
    final placeLabel = event.place?.name ?? 'Локация в описании';
    // normal: rounded-2xl = 32; featured: rounded-3xl (в @theme не переопределён,
    // значит дефолт Tailwind v4 = 1.5rem = 24) + ring вместо border.
    final radius = featured ? AppRadius.xl : AppRadius.xl2;

    return InkWell(
      onTap: () => context.push('/events/${event.id}'),
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(radius),
          border: featured
              ? Border.all(color: AppColors.border.withValues(alpha: 0.4))
              : Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // cover 16:9
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(
                    color: AppColors.secondary,
                    child: event.coverUrl != null
                        ? Image.network(
                            event.coverUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) =>
                                const _CoverPlaceholder(),
                          )
                        : const _CoverPlaceholder(),
                  ),
                  if (event.price != null)
                    Positioned(
                      right: 8, // right-2
                      top: 8, // top-2
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10, // px-2.5
                          vertical: 4, // py-1
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.background.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                        // web: text-mono-label text-foreground (Geist Mono),
                        // бейдж наследует базовый размер (16px).
                        child: Text(
                          event.price!.toUpperCase(),
                          style: monoLabelStyle(
                            fontSize: 16,
                            color: AppColors.foreground,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // контент-блок p-4 gap-2 (+ featured gradient)
            _ContentBlock(
              event: event,
              featured: featured,
              dateLabel: dateLabel,
              placeLabel: placeLabel,
            ),
          ],
        ),
      ),
    );
  }
}

class _ContentBlock extends StatelessWidget {
  const _ContentBlock({
    required this.event,
    required this.featured,
    required this.dateLabel,
    required this.placeLabel,
  });

  final EventMarker event;
  final bool featured;
  final String dateLabel;
  final String placeLabel;

  // Два radial-gradient'а как в getFeaturedGradient (vibes[0] из 0%,0% и
  // vibes[1] из 100%,100%). color-mix 60%/45% с transparent ≈ alpha.
  List<Widget> _gradientLayers() {
    if (!featured || event.vibes.isEmpty) return const [];
    final a = event.vibes[0].color;
    final b = event.vibes.length > 1 ? event.vibes[1].color : a;
    return [
      DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(-1, -1), // at 0% 0%
            radius: 1.3,
            colors: [a.withValues(alpha: 0.6), a.withValues(alpha: 0)],
            stops: const [0, 0.6],
          ),
        ),
        child: const SizedBox.expand(),
      ),
      DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(1, 1), // at 100% 100%
            radius: 1.0,
            colors: [b.withValues(alpha: 0.45), b.withValues(alpha: 0)],
            stops: const [0, 0.6],
          ),
        ),
        child: const SizedBox.expand(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.all(16), // p-4
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            event.title,
            maxLines: 2, // line-clamp-2
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16, // text-base
              fontWeight: FontWeight.w600, // font-semibold
              height: 1.375, // leading-snug
            ),
          ),
          if (event.vibes.isNotEmpty) ...[
            const SizedBox(height: 8), // gap-2
            Wrap(
              spacing: 6, // gap-1.5
              runSpacing: 6,
              children: [
                for (final v in event.vibes.take(3))
                  _VibeBadge(vibe: v, fontSize: 10, hPad: 8, vPad: 2),
              ],
            ),
          ],
          const SizedBox(height: 8), // gap-2
          // мета — gap-1 text-xs muted
          _MetaRow(icon: LucideIcons.calendar, text: dateLabel, mono: true),
          const SizedBox(height: 4),
          _MetaRow(icon: LucideIcons.mapPin, text: placeLabel, truncate: true),
          const SizedBox(height: 4),
          _MetaRow(
            icon: LucideIcons.users,
            text:
                '${event.attendeesCount.going} идут · ${event.attendeesCount.interested} интересно',
            mono: true,
          ),
        ],
      ),
    );

    final layers = _gradientLayers();
    if (layers.isEmpty) return content;
    return Stack(
      children: [
        Positioned.fill(child: layers[0]),
        Positioned.fill(child: layers[1]),
        content,
      ],
    );
  }
}

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Icon(
        LucideIcons.calendar,
        size: 48, // size-12
        color: AppColors.mutedForeground,
      ),
    );
  }
}

class _VibeBadge extends StatelessWidget {
  const _VibeBadge({
    required this.vibe,
    required this.fontSize,
    required this.hPad,
    required this.vPad,
  });

  final Vibe vibe;
  final double fontSize;
  final double hPad;
  final double vPad;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
      decoration: BoxDecoration(
        color: vibe.color,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        vibe.label,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w500, // font-medium
          color: AppColors.background, // text-background
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.icon,
    required this.text,
    this.mono = false,
    this.truncate = false,
  });

  final IconData icon;
  final String text;
  final bool mono;
  final bool truncate;

  @override
  Widget build(BuildContext context) {
    // mono → text-mono-label (Geist Mono, UPPERCASE, ls .08em); иначе обычный sans.
    final label = Text(
      mono ? text.toUpperCase() : text,
      maxLines: 1,
      overflow: truncate ? TextOverflow.ellipsis : TextOverflow.clip,
      style: mono
          ? monoLabelStyle(fontSize: 12, color: AppColors.mutedForeground)
          : const TextStyle(fontSize: 12, color: AppColors.mutedForeground),
    );
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.mutedForeground), // size-3.5
        const SizedBox(width: 6), // gap-1.5
        truncate ? Expanded(child: label) : Flexible(child: label),
      ],
    );
  }
}
