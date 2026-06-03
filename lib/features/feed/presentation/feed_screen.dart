// lib/features/feed/presentation/feed_screen.dart
//
// Порт ../frontend/src/app/(app)/feed/page.tsx + feed-list.tsx
// + checkins-infinite-list.tsx.
//   main: max-w-2xl px-4 py-6;
//   h1 «Лента» text-3xl font-bold leading-[1.05] mb-4;
//   FeedList → состояния loading / error / empty / данные.
// loading: «Загружаем ленту...» (text-muted, py-12, center);
// error:   «Не удалось загрузить ленту» (text-destructive);
// empty:   «Добавьте друзей чтобы видеть их чек-ины»;
// данные:  список карточек gap-4 + «Загружаем...» при догрузке.
// Инфинит-скролл триггерится контроллером скролла (rootMargin 200px).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../checkins/presentation/checkin_card.dart';
import '../application/feed_controller.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  final _scroll = ScrollController();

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

  // rootMargin 200px из IntersectionObserver → префетч за 200px до конца.
  void _onScroll() {
    if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
      ref.read(feedControllerProvider.notifier).fetchNext();
    }
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(feedControllerProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          controller: _scroll,
          // py-6 (24) + px-4 (16), снизу запас под навбар.
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
          children: [
            const Text(
              'Лента',
              style: TextStyle(
                fontSize: 30, // text-3xl
                fontWeight: FontWeight.w700, // font-bold
                height: 1.05, // leading-[1.05]
              ),
            ),
            const SizedBox(height: 16), // mb-4
            async.when(
              loading: () => const _Centered(
                'Загружаем ленту...',
                color: AppColors.mutedForeground,
              ),
              error: (_, _) => const _Centered(
                'Не удалось загрузить ленту',
                color: AppColors.destructive,
              ),
              data: (state) {
                if (state.items.isEmpty) {
                  return const _Centered(
                    'Добавьте друзей чтобы видеть их чек-ины',
                    color: AppColors.mutedForeground,
                  );
                }
                final notifier = ref.read(feedControllerProvider.notifier);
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
            ),
          ],
        ),
      ),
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
