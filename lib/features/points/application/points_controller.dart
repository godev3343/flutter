// lib/features/points/application/points_controller.dart
//
// Курсорная пагинация истории поинтов (≈ usePointsTransactions из веба:
// useInfiniteQuery, queryKey ["points","history"], enabled по accessToken).
// Накапливаем страницы; cursor берём из next-URL (CursorPagination).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_controller.dart';
import '../data/points_models.dart';
import '../data/points_repository.dart';

part 'points_controller.g.dart';

/// Sentinel для copyWith: отличает «не передано» от явного null (иначе
/// `?? this.x` не зануляет nullable-поле — латентный footgun).
const Object _noChange = Object();

/// Накопленное состояние истории поинтов.
class PointsHistoryState {
  const PointsHistoryState({
    required this.items,
    required this.nextCursor,
    this.isLoadingMore = false,
    this.hasLoadMoreError = false,
  });

  final List<PointsTransaction> items;
  final String? nextCursor;
  final bool isLoadingMore;

  /// Догрузка упала — ждём ручного retry, не молотим API на скролле.
  final bool hasLoadMoreError;

  bool get hasMore => nextCursor != null;

  PointsHistoryState copyWith({
    List<PointsTransaction>? items,
    Object? nextCursor = _noChange,
    bool? isLoadingMore,
    bool? hasLoadMoreError,
  }) {
    return PointsHistoryState(
      items: items ?? this.items,
      nextCursor: identical(nextCursor, _noChange)
          ? this.nextCursor
          : nextCursor as String?,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasLoadMoreError: hasLoadMoreError ?? this.hasLoadMoreError,
    );
  }
}

@riverpod
class PointsHistory extends _$PointsHistory {
  @override
  Future<PointsHistoryState> build() async {
    // gate: история приватная — грузим только для авторизованного юзера
    // (≈ enabled: Boolean(accessToken) в вебе).
    final auth = ref.watch(authControllerProvider);
    if (auth is! AuthAuthenticated) {
      return const PointsHistoryState(items: [], nextCursor: null);
    }
    final page =
        await ref.watch(pointsRepositoryProvider).fetchPointsTransactions();
    return PointsHistoryState(
      items: page.results,
      nextCursor: extractPointsCursor(page.next),
    );
  }

  /// Догрузка следующей страницы (≈ fetchNextPage). Идемпотентна.
  Future<void> loadMore() async {
    final current = state.valueOrNull;
    if (current == null ||
        !current.hasMore ||
        current.isLoadingMore ||
        current.hasLoadMoreError) {
      return;
    }

    state = AsyncData(current.copyWith(isLoadingMore: true));
    try {
      final page = await ref
          .read(pointsRepositoryProvider)
          .fetchPointsTransactions(cursor: current.nextCursor);
      state = AsyncData(
        PointsHistoryState(
          items: [...current.items, ...page.results],
          nextCursor: extractPointsCursor(page.next),
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(isLoadingMore: false, hasLoadMoreError: true),
      );
    }
  }

  /// Повторить догрузку после ошибки (тап по «Повторить»).
  void retryLoadMore() {
    final current = state.valueOrNull;
    if (current == null || !current.hasLoadMoreError) return;
    state = AsyncData(current.copyWith(hasLoadMoreError: false));
    loadMore();
  }
}
