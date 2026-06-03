// lib/features/leaderboard/application/leaderboard_controllers.dart
//
// Offset-пагинация рейтинга (≈ useInfiniteQuery из веба: useGlobalLeaderboard /
// useFriendsLeaderboard). Один параметризованный AsyncNotifier — family по
// флагу `friends` (true → /friends, false → глобальный). Накапливаем страницы
// в стейте; hasMore/offset берём из next-URL (LimitOffsetPagination).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_controller.dart';
import '../data/leaderboard_models.dart';
import '../data/leaderboard_repository.dart';

part 'leaderboard_controllers.g.dart';

/// Sentinel для copyWith: отличает «не передано» от явного null (иначе
/// `?? this.x` не даёт занулить nullable-поле — латентный footgun).
const Object _noChange = Object();

/// Накопленное состояние рейтинга.
class LeaderboardState {
  const LeaderboardState({
    required this.items,
    required this.nextOffset,
    this.count,
    this.isLoadingMore = false,
    this.hasLoadMoreError = false,
  });

  final List<LeaderboardRow> items;
  final int? nextOffset;
  final int? count;
  final bool isLoadingMore;

  /// Догрузка упала — не дёргаем API на каждый скролл, ждём ручного retry.
  final bool hasLoadMoreError;

  bool get hasMore => nextOffset != null;

  LeaderboardState copyWith({
    List<LeaderboardRow>? items,
    Object? nextOffset = _noChange,
    int? count,
    bool? isLoadingMore,
    bool? hasLoadMoreError,
  }) {
    return LeaderboardState(
      items: items ?? this.items,
      nextOffset:
          identical(nextOffset, _noChange) ? this.nextOffset : nextOffset as int?,
      count: count ?? this.count,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasLoadMoreError: hasLoadMoreError ?? this.hasLoadMoreError,
    );
  }
}

@riverpod
class Leaderboard extends _$Leaderboard {
  @override
  Future<LeaderboardState> build(bool friends) async {
    // friends-рейтинг приватный — гейтим по auth в провайдере (≈ enabled:
    // Boolean(accessToken) в useFriendsLeaderboard), не полагаясь на router-guard.
    if (friends) {
      final auth = ref.watch(authControllerProvider);
      if (auth is! AuthAuthenticated) {
        return const LeaderboardState(items: [], nextOffset: null);
      }
    }
    final page = await ref
        .watch(leaderboardRepositoryProvider)
        .fetchLeaderboard(friends: friends);
    return LeaderboardState(
      items: page.results,
      nextOffset: extractOffset(page.next),
      count: page.count,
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
          .read(leaderboardRepositoryProvider)
          .fetchLeaderboard(friends: friends, offset: current.nextOffset);
      state = AsyncData(
        LeaderboardState(
          items: [...current.items, ...page.results],
          nextOffset: extractOffset(page.next),
          count: page.count ?? current.count,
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
