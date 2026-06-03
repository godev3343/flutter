// lib/features/checkins/presentation/my_checkins_list.dart
//
// Порт ../frontend/src/features/checkins/components/my-checkins-list.tsx
// + checkins-infinite-list.tsx. Состояния: loading / error / empty / данные.
//   loading: "Загружаем чек-ины..." (text-muted, py-12, center)
//   error:   "Не удалось загрузить чек-ины" (text-destructive)
//   empty:   "Пока нет чек-инов — сделайте первый на карте"
//   данные:  список карточек gap-4 + "Загружаем..." при догрузке.
// Догрузка следующей страницы триггерится из ProfileScreen (scroll).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../application/my_checkins_controller.dart';
import 'checkin_card.dart';

class MyCheckinsList extends ConsumerWidget {
  const MyCheckinsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(myCheckinsControllerProvider);

    return async.when(
      loading: () => const _Centered(
        'Загружаем чек-ины...',
        color: AppColors.mutedForeground,
      ),
      error: (_, _) => const _Centered(
        'Не удалось загрузить чек-ины',
        color: AppColors.destructive,
      ),
      data: (state) {
        if (state.items.isEmpty) {
          return const _Centered(
            'Пока нет чек-инов — сделайте первый на карте',
            color: AppColors.mutedForeground,
          );
        }
        final notifier = ref.read(myCheckinsControllerProvider.notifier);
        return Column(
          children: [
            for (var i = 0; i < state.items.length; i++) ...[
              if (i > 0) const SizedBox(height: 16), // gap-4
              CheckinCard(
                checkin: state.items[i],
                onLike: () => notifier.toggleLike(state.items[i].id),
              ),
            ],
            if (state.isFetchingNext) ...[
              const SizedBox(height: 16),
              const Text(
                'Загружаем...',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.mutedForeground,
                ),
              ),
            ] else if (state.hasNextError) ...[
              const SizedBox(height: 16),
              TextButton(
                onPressed: notifier.retryNext,
                child: const Text('Не удалось загрузить. Повторить'),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _Centered extends StatelessWidget {
  const _Centered(this.text, {required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48), // py-12
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: color),
        ),
      ),
    );
  }
}
