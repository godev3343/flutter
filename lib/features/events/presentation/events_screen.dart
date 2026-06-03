// lib/features/events/presentation/events_screen.dart
//
// Афиша. Порт ../frontend/src/app/(app)/events/page.tsx + events-list.tsx.
//   main: max-w-6xl px-4 py-4 pb-24, gap-4;
//   header gap-3: h1 «Афиша» text-3xl(30) font-bold leading-[1.05] + date-чипы;
//   EventsList: grid gap-4 (на мобиле один столбец) с состояниями
//     loading (спиннер) / error / empty / данные. Первая карточка при total≥3 —
//     featured. Инфинит-скролл (rootMargin 200px).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../application/event_date_filter.dart';
import '../application/events_list_controller.dart';
import 'widgets/event_card.dart';

class EventsScreen extends ConsumerStatefulWidget {
  const EventsScreen({super.key});

  @override
  ConsumerState<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends ConsumerState<EventsScreen> {
  final _scroll = ScrollController();

  // Локальный date-фильтр (как useState в вебе, не в URL). Старт — «Неделя».
  DateFilterPreset _preset = DateFilterPreset.week;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  // rootMargin 200px → префетч за 200px до конца.
  void _onScroll() {
    if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
      ref.read(eventsListControllerProvider(_preset).notifier).fetchNext();
    }
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(eventsListControllerProvider(_preset));

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          controller: _scroll,
          // py-4 (16) + px-4 (16), pb-24 запас под навбар.
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          children: [
            // header gap-3
            const Text(
              'Афиша',
              style: TextStyle(
                fontSize: 30, // text-3xl
                fontWeight: FontWeight.w700, // font-bold
                height: 1.05, // leading-[1.05]
              ),
            ),
            const SizedBox(height: 12), // gap-3
            _DateFilterChips(
              value: _preset,
              onChange: (p) => setState(() => _preset = p),
            ),
            const SizedBox(height: 16), // gap-4 между header и списком
            async.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 40), // py-10
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.mutedForeground,
                    ),
                  ),
                ),
              ),
              error: (_, _) => const _Centered('Не удалось загрузить события'),
              data: (state) {
                if (state.items.isEmpty) {
                  return const _Centered(
                    'Событий не найдено. Попробуйте сменить фильтры.',
                  );
                }
                final notifier =
                    ref.read(eventsListControllerProvider(_preset).notifier);
                final total = state.items.length;
                return Column(
                  children: [
                    for (var i = 0; i < total; i++) ...[
                      if (i > 0) const SizedBox(height: 16), // gap-4
                      EventCard(
                        event: state.items[i],
                        featured: i == 0 && total >= 3,
                      ),
                    ],
                    if (state.isFetchingNext) ...[
                      const SizedBox(height: 24), // py-6
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ] else if (state.hasNextError) ...[
                      const SizedBox(height: 24),
                      TextButton(
                        onPressed: notifier.retryNext,
                        child: const Text('Не удалось загрузить. Повторить'),
                      ),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Ряд date-чипов (≈ EventDateFilter на ToggleChip). Горизонтальный скролл.
class _DateFilterChips extends StatelessWidget {
  const _DateFilterChips({required this.value, required this.onChange});

  final DateFilterPreset value;
  final ValueChanged<DateFilterPreset> onChange;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final p in DateFilterPreset.values) ...[
            if (p != DateFilterPreset.values.first)
              const SizedBox(width: 8), // gap-2
            _ToggleChip(
              label: p.label,
              active: p == value,
              onTap: () => onChange(p),
            ),
          ],
        ],
      ),
    );
  }
}

/// Pill-чип. Порт ../frontend/src/components/ui/toggle-chip.tsx (size md).
class _ToggleChip extends StatelessWidget {
  const _ToggleChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200), // duration-200
        padding: const EdgeInsets.symmetric(
          horizontal: 16, // px-4
          vertical: 6, // py-1.5
        ),
        decoration: BoxDecoration(
          color: active
              ? AppColors.primary
              : AppColors.secondary.withValues(alpha: 0.6), // bg-secondary/60
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: Border.all(
            color: active ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14, // text-sm
            fontWeight: FontWeight.w500, // font-medium
            color: active ? AppColors.primaryForeground : AppColors.foreground,
          ),
        ),
      ),
    );
  }
}

class _Centered extends StatelessWidget {
  const _Centered(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40), // py-10
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14, // text-sm
            color: AppColors.mutedForeground,
          ),
        ),
      ),
    );
  }
}
