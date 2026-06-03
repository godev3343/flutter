// lib/features/checkins/application/my_checkins_controller.dart
//
// Курсорная пагинация моих чек-инов (≈ useInfiniteQuery из веба).
// Накапливаем страницы в стейте; hasNext/cursor берём из поля next URL.
// Лайк/анлайк — оптимистично патчим элемент в стейте (порт use-like-checkin).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/checkin_models.dart';
import '../data/checkins_repository.dart';

part 'my_checkins_controller.g.dart';

/// Накопленное состояние ленты моих чек-инов.
class MyCheckinsState {
  const MyCheckinsState({
    required this.items,
    required this.nextCursor,
    this.isFetchingNext = false,
    this.hasNextError = false,
  });

  final List<CheckIn> items;
  final String? nextCursor;
  final bool isFetchingNext;

  /// Догрузка упала — не дёргаем API на каждый скролл, ждём ручного retry
  /// (≈ isFetchNextPageError из react-query).
  final bool hasNextError;

  bool get hasNext => nextCursor != null;

  MyCheckinsState copyWith({
    List<CheckIn>? items,
    String? nextCursor,
    bool? isFetchingNext,
    bool? hasNextError,
  }) {
    return MyCheckinsState(
      items: items ?? this.items,
      nextCursor: nextCursor ?? this.nextCursor,
      isFetchingNext: isFetchingNext ?? this.isFetchingNext,
      hasNextError: hasNextError ?? this.hasNextError,
    );
  }
}

@riverpod
class MyCheckinsController extends _$MyCheckinsController {
  @override
  Future<MyCheckinsState> build() async {
    final page = await ref.watch(checkinsRepositoryProvider).fetchMyCheckins();
    return MyCheckinsState(
      items: page.results,
      nextCursor: extractCursor(page.next),
    );
  }

  /// Догрузка следующей страницы (≈ fetchNextPage). Идемпотентна.
  /// При ошибке выставляет [hasNextError] и больше не дёргает API,
  /// пока [retryNext] не сбросит флаг — иначе скролл у края при стабильной
  /// ошибке молотил бы запросы в цикле.
  Future<void> fetchNext() async {
    final current = state.valueOrNull;
    if (current == null ||
        !current.hasNext ||
        current.isFetchingNext ||
        current.hasNextError) {
      return;
    }

    state = AsyncData(current.copyWith(isFetchingNext: true));
    try {
      final page = await ref
          .read(checkinsRepositoryProvider)
          .fetchMyCheckins(current.nextCursor);
      state = AsyncData(
        MyCheckinsState(
          items: [...current.items, ...page.results],
          nextCursor: extractCursor(page.next),
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(isFetchingNext: false, hasNextError: true),
      );
    }
  }

  /// Повторить догрузку после ошибки (тап по «Повторить»).
  void retryNext() {
    final current = state.valueOrNull;
    if (current == null || !current.hasNextError) return;
    state = AsyncData(current.copyWith(hasNextError: false));
    fetchNext();
  }

  /// Оптимистичный лайк/анлайк (порт use-like-checkin).
  Future<void> toggleLike(String id) async {
    final current = state.valueOrNull;
    if (current == null) return;

    final idx = current.items.indexWhere((c) => c.id == id);
    if (idx == -1) return;
    final target = current.items[idx];
    final wasLiked = target.isLiked;

    List<CheckIn> patch(bool liked) {
      final next = [...current.items];
      next[idx] = target.copyWith(
        isLiked: liked,
        likesCount: (target.likesCount + (liked ? 1 : -1)).clamp(0, 1 << 31),
      );
      return next;
    }

    state = AsyncData(current.copyWith(items: patch(!wasLiked)));
    try {
      final repo = ref.read(checkinsRepositoryProvider);
      if (wasLiked) {
        await repo.unlike(id);
      } else {
        await repo.like(id);
      }
    } catch (_) {
      // Откат — возвращаем исходное состояние элемента.
      final reverted = state.valueOrNull;
      if (reverted != null) {
        final ri = reverted.items.indexWhere((c) => c.id == id);
        if (ri != -1) {
          final items = [...reverted.items];
          items[ri] = target;
          state = AsyncData(reverted.copyWith(items: items));
        }
      }
    }
  }
}
