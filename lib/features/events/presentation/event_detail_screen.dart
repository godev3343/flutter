// lib/features/events/presentation/event_detail_screen.dart
//
// Деталь события. Порт ../frontend/src/app/(app)/events/[id]/page.tsx
// + event-detail-view.tsx + loading.tsx + error.tsx.
//   обёртка: max-w-3xl px-4 py-4 pb-24, gap-4;
//   сверху ghost-кнопка «← К афише»;
//   состояния: loading (скелетоны), error (заголовок+текст+кнопки),
//     данные (cover, заголовок, vibe-бейджи, мета: дата/место/участники/цена,
//     кнопка «Иду», блок организатора с бордерами, описание, «Открыть на сайте»).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/brand/mono_label.dart';
import '../../../core/widgets/brand/user_avatar.dart';
import '../application/event_detail_controller.dart';
import '../data/event_models.dart';
import 'event_date_format.dart';
import 'widgets/attendance_button.dart';

class EventDetailScreen extends ConsumerWidget {
  const EventDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(eventDetailControllerProvider(id));

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          // py-4 (16) + px-4 (16), pb-24 запас под навбар.
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          children: [
            // ghost «← К афише», w-fit, size sm.
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => context.go('/events'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.foreground,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('← К афише', style: TextStyle(fontSize: 14)),
              ),
            ),
            const SizedBox(height: 16), // gap-4
            async.when(
              loading: () => const _DetailSkeleton(),
              error: (_, _) => _DetailError(id: id),
              data: (event) => _DetailBody(event: event),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailBody extends ConsumerWidget {
  const _DetailBody({required this.event});

  final EventDetail event;

  Future<void> _openUrl(BuildContext context) async {
    final uri = Uri.tryParse(event.url!);
    if (uri == null) return;
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      showErrorToast(context, 'Не удалось открыть ссылку');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dateLabel = formatEventDetailDate(event.startsAt);
    final endLabel = event.endsAt != null
        ? formatEventTime(event.endsAt!)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // cover (только если есть) — aspect 16:9 rounded-2xl
        if (event.coverUrl != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xl2),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: ColoredBox(
                color: AppColors.secondary,
                child: Image.network(
                  event.coverUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20), // gap-5
        ],

        // заголовок + бейджи + мета (gap-3 внутри)
        Text(
          event.title,
          style: const TextStyle(
            fontSize: 24, // text-2xl
            fontWeight: FontWeight.w600, // font-semibold
            height: 1.25, // leading-tight
          ),
        ),
        if (event.vibes.isNotEmpty) ...[
          const SizedBox(height: 12), // gap-3
          Wrap(
            spacing: 6, // gap-1.5
            runSpacing: 6,
            children: [for (final v in event.vibes) _DetailVibeBadge(vibe: v)],
          ),
        ],
        const SizedBox(height: 12), // gap-3
        // мета — gap-2 text-sm muted
        _MetaRow(
          icon: LucideIcons.calendar,
          mono: true,
          text: endLabel != null ? '$dateLabel – $endLabel' : dateLabel,
        ),
        if (event.place != null) ...[
          const SizedBox(height: 8), // gap-2
          _MetaRow(
            icon: LucideIcons.mapPin,
            text: event.place!.name,
            truncate: true,
          ),
        ],
        const SizedBox(height: 8),
        _MetaRow(icon: LucideIcons.users, text: _attendeesLabel()),
        if (event.price != null) ...[
          const SizedBox(height: 8),
          Text(
            event.price!,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500, // font-medium
              color: AppColors.foreground,
            ),
          ),
        ],

        const SizedBox(height: 20), // gap-5
        _AttendanceSection(event: event),

        const SizedBox(height: 20), // gap-5
        // организатор — border-y py-3
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12), // py-3
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.border),
              bottom: BorderSide(color: AppColors.border),
            ),
          ),
          child: Row(
            children: [
              UserAvatar(
                src: event.organizer.avatarUrl,
                name: event.organizer.displayName,
                size: 32, // sm
              ),
              const SizedBox(width: 12), // gap-3
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Организатор',
                    style: TextStyle(
                      fontSize: 12, // text-xs
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  // Имя организатора — ссылка на /users/{id} (web: Link
                  // hover:underline). Дефолтный id '0' («Без организатора»)
                  // не кликабелен.
                  Builder(
                    builder: (context) {
                      const nameStyle = TextStyle(
                        fontSize: 14, // text-sm
                        fontWeight: FontWeight.w500, // font-medium
                      );
                      final name = Text(
                        event.organizer.displayName,
                        style: nameStyle,
                      );
                      if (event.organizer.id == '0') return name;
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () =>
                            context.push('/users/${event.organizer.id}'),
                        child: name,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),

        if (event.description != null && event.description!.isNotEmpty) ...[
          const SizedBox(height: 20), // gap-5
          Text(
            event.description!,
            style: const TextStyle(
              fontSize: 14, // text-sm
              height: 1.625, // leading-relaxed
            ),
          ),
        ],

        if (event.url != null) ...[
          const SizedBox(height: 20), // gap-5
          OutlinedButton.icon(
            onPressed: () => _openUrl(context),
            icon: const Icon(LucideIcons.externalLink, size: 16),
            label: const Text('Открыть на сайте'),
          ),
        ],
      ],
    );
  }

  // "{going} идут [· {interested} интересно] [· из друзей: A, B и ещё N]"
  String _attendeesLabel() {
    final buf = StringBuffer('${event.attendeesCount.going} идут');
    if (event.attendeesCount.interested > 0) {
      buf.write(' · ${event.attendeesCount.interested} интересно');
    }
    final friends = event.friendsAttending;
    if (friends.isNotEmpty) {
      final names = friends.take(3).map((f) => f.displayName).join(', ');
      final extra = friends.length > 3 ? ' и ещё ${friends.length - 3}' : '';
      buf.write(' · из друзей: $names$extra');
    }
    return buf.toString();
  }
}

/// Кнопка RSVP с локальным pending: пока летит запрос — спиннер + disabled
/// (≈ mut.isPending в attendance-button.tsx), хотя стейт уже флипнут оптимистично.
class _AttendanceSection extends ConsumerStatefulWidget {
  const _AttendanceSection({required this.event});

  final EventDetail event;

  @override
  ConsumerState<_AttendanceSection> createState() => _AttendanceSectionState();
}

class _AttendanceSectionState extends ConsumerState<_AttendanceSection> {
  bool _pending = false;

  Future<void> _toggle() async {
    if (_pending) return;
    setState(() => _pending = true);
    try {
      await ref
          .read(eventDetailControllerProvider(widget.event.id).notifier)
          .toggleAttendance(going: !widget.event.isGoing);
    } catch (_) {
      if (mounted) showErrorToast(context, 'Что-то пошло не так');
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AttendanceButton(
      isGoing: widget.event.isGoing,
      pending: _pending,
      onPressed: _toggle,
    );
  }
}

class _DetailVibeBadge extends StatelessWidget {
  const _DetailVibeBadge({required this.vibe});

  final Vibe vibe;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 2,
      ), // px-2.5 py-0.5
      decoration: BoxDecoration(
        color: vibe.color,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        vibe.label,
        style: const TextStyle(
          fontSize: 12, // text-xs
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
    // mono → text-mono-label (Geist Mono, UPPERCASE, ls .08em); иначе sans.
    final label = Text(
      mono ? text.toUpperCase() : text,
      maxLines: truncate ? 1 : null,
      overflow: truncate ? TextOverflow.ellipsis : TextOverflow.clip,
      style: mono
          ? monoLabelStyle(fontSize: 14, color: AppColors.mutedForeground)
          : const TextStyle(fontSize: 14, color: AppColors.mutedForeground),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(
            icon,
            size: 16,
            color: AppColors.mutedForeground,
          ), // size-4
        ),
        const SizedBox(width: 8), // gap-2
        Expanded(child: label),
      ],
    );
  }
}

/// loading.tsx: «← К афише» уже сверху; здесь скелетоны контента.
class _DetailSkeleton extends StatelessWidget {
  const _DetailSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // cover aspect-video rounded-2xl
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl2),
          child: const AspectRatio(aspectRatio: 16 / 9, child: _SkeletonBox()),
        ),
        const SizedBox(height: 16),
        const _SkeletonBox(height: 32, widthFactor: 0.66), // h-8 w-2/3
        const SizedBox(height: 16),
        const _SkeletonBox(height: 16, widthFactor: 0.5), // h-4 w-1/2
        const SizedBox(height: 16),
        const _SkeletonBox(height: 128), // h-32 w-full
      ],
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({this.height, this.widthFactor});

  final double? height;
  final double? widthFactor;

  @override
  Widget build(BuildContext context) {
    final box = Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
    );
    if (widthFactor == null) return box;
    return Align(
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(widthFactor: widthFactor, child: box),
    );
  }
}

/// error.tsx: заголовок + пояснение + «Повторить» / «К афише».
class _DetailError extends ConsumerWidget {
  const _DetailError({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          const Text(
            'Не удалось загрузить событие',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20, // text-xl
              fontWeight: FontWeight.w600,
              color: AppColors.foreground,
            ),
          ),
          const SizedBox(height: 16), // gap-4
          const Text(
            'Возможно, оно было удалено или у тебя нет доступа.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: () =>
                    ref.invalidate(eventDetailControllerProvider(id)),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                child: const Text('Повторить'),
              ),
              const SizedBox(width: 8), // gap-2
              FilledButton(
                onPressed: () => context.go('/events'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                child: const Text('К афише'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
