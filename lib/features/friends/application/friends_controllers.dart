// lib/features/friends/application/friends_controllers.dart
//
// Riverpod-провайдеры фичи «Друзья». Порт ../frontend/src/features/friends/hooks.ts.
//   FriendsList / IncomingRequests / OutgoingRequests — инфинит-списки
//     (≈ useInfiniteQuery, курсор-offset в next-URL).
//   SearchUsers(query) — поиск (≈ useQuery, enabled при len>=2).
//   FriendsActions — мутации accept/decline/cancel/remove/send с оптимистичным
//     удалением из списков и инвалидацией поиска (≈ use*Mutation).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/friends_models.dart';
import '../data/friends_repository.dart';

part 'friends_controllers.g.dart';

/// Накопленное состояние инфинит-списка (друзья/входящие/исходящие).
class FriendsListState {
  const FriendsListState({
    required this.items,
    required this.nextCursor,
    this.isFetchingNext = false,
    this.hasNextError = false,
  });

  final List<Friendship> items;
  final String? nextCursor;
  final bool isFetchingNext;
  final bool hasNextError;

  bool get hasNext => nextCursor != null;

  FriendsListState copyWith({
    List<Friendship>? items,
    String? nextCursor,
    bool? isFetchingNext,
    bool? hasNextError,
  }) {
    return FriendsListState(
      items: items ?? this.items,
      nextCursor: nextCursor ?? this.nextCursor,
      isFetchingNext: isFetchingNext ?? this.isFetchingNext,
      hasNextError: hasNextError ?? this.hasNextError,
    );
  }
}

/// База для трёх инфинит-списков: дублируем только источник страниц.
mixin _FriendsListPaging on AutoDisposeAsyncNotifier<FriendsListState> {
  FriendsRepository get repo => ref.read(friendsRepositoryProvider);

  Future<Paginated<Friendship>> fetchPage(String? cursor);

  Future<FriendsListState> loadFirst() async {
    final page = await fetchPage(null);
    return FriendsListState(
      items: page.results,
      nextCursor: extractOffset(page.next),
    );
  }

  /// Догрузка следующей страницы (≈ fetchNextPage). Идемпотентна.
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
      final page = await fetchPage(current.nextCursor);
      state = AsyncData(
        FriendsListState(
          items: [...current.items, ...page.results],
          nextCursor: extractOffset(page.next),
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(isFetchingNext: false, hasNextError: true),
      );
    }
  }

  void retryNext() {
    final current = state.valueOrNull;
    if (current == null || !current.hasNextError) return;
    state = AsyncData(current.copyWith(hasNextError: false));
    fetchNext();
  }

  /// Удаляет элемент по predicate (оптимистично, для мутаций).
  void removeWhere(bool Function(Friendship) predicate) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(items: current.items.where((i) => !predicate(i)).toList()),
    );
  }

  /// Снимок текущего стейта для отката оптимистичной мутации (≈ onMutate ctx).
  FriendsListState? snapshot() => state.valueOrNull;

  /// Восстановление снимка при ошибке мутации (≈ onError → setQueryData).
  void restore(FriendsListState? snap) {
    if (snap != null) state = AsyncData(snap);
  }
}

@riverpod
class FriendsListController extends _$FriendsListController with _FriendsListPaging {
  @override
  Future<FriendsListState> build() => loadFirst();

  @override
  Future<Paginated<Friendship>> fetchPage(String? cursor) =>
      repo.fetchFriends(cursor);
}

@riverpod
class IncomingRequestsController extends _$IncomingRequestsController
    with _FriendsListPaging {
  @override
  Future<FriendsListState> build() => loadFirst();

  @override
  Future<Paginated<Friendship>> fetchPage(String? cursor) =>
      repo.fetchIncoming(cursor);
}

@riverpod
class OutgoingRequestsController extends _$OutgoingRequestsController
    with _FriendsListPaging {
  @override
  Future<FriendsListState> build() => loadFirst();

  @override
  Future<Paginated<Friendship>> fetchPage(String? cursor) =>
      repo.fetchOutgoing(cursor);
}

/// Поиск пользователей. enabled при query.trim().length >= 2 (иначе пусто).
@riverpod
class SearchUsersController extends _$SearchUsersController {
  @override
  Future<List<PublicUser>?> build(String query) async {
    if (query.trim().length < 2) return null; // плейсхолдер вместо запроса
    final page = await ref.read(friendsRepositoryProvider).searchUsers(query);
    return page.results;
  }
}

/// Профиль чужого юзера для экрана /users/{id} (порт useUserProfile из
/// hooks.ts). В вебе refetchOnMount: 'always' и без долгого кеша → autoDispose
/// (дефолт @riverpod), family по id. UI сам обрабатывает friendshipStatus.self
/// (редирект на /profile).
@riverpod
Future<UserProfile> userProfile(UserProfileRef ref, int id) {
  return ref.read(friendsRepositoryProvider).fetchUserProfile(id);
}

/// Достаёт friendship_id заявки по userId из загруженных списков incoming/
/// outgoing (порт useFriendshipIdLookup): бэк не отдаёт friendship_id в выдаче
/// поиска, а для «Отменить»/«Принять» он нужен. Подписка на оба списка заодно
/// прогревает их кеш, как в вебе (SearchUsersPanel держит обе подписки).
@riverpod
int? friendshipIdLookup(FriendshipIdLookupRef ref, int userId) {
  final incoming = ref.watch(incomingRequestsControllerProvider).valueOrNull;
  final outgoing = ref.watch(outgoingRequestsControllerProvider).valueOrNull;
  for (final f in [...?incoming?.items, ...?outgoing?.items]) {
    if (f.user.id == userId) return f.id;
  }
  return null;
}

/// Мутации над дружбой. setProfileStatus из веба здесь не нужен (профиль
/// чужого юзера на мобиле пока не открывается), оставляем только инвалидацию
/// списков + поиска и оптимистичное удаление из соответствующего списка.
@riverpod
class FriendsActions extends _$FriendsActions {
  @override
  void build() {}

  FriendsRepository get _repo => ref.read(friendsRepositoryProvider);

  Future<void> accept({required int requestId, required int userId}) async {
    final notifier = ref.read(incomingRequestsControllerProvider.notifier);
    final prev = notifier.snapshot();
    notifier.removeWhere((i) => i.id == requestId);
    try {
      await _repo.acceptRequest(requestId);
    } catch (_) {
      notifier.restore(prev);
      rethrow;
    }
    ref.invalidate(friendsListControllerProvider);
    ref.invalidate(searchUsersControllerProvider);
  }

  Future<void> decline({required int requestId, required int userId}) async {
    final notifier = ref.read(incomingRequestsControllerProvider.notifier);
    final prev = notifier.snapshot();
    notifier.removeWhere((i) => i.id == requestId);
    try {
      await _repo.declineRequest(requestId);
    } catch (_) {
      notifier.restore(prev);
      rethrow;
    }
    ref.invalidate(searchUsersControllerProvider);
  }

  Future<void> cancel({required int requestId, required int userId}) async {
    final notifier = ref.read(outgoingRequestsControllerProvider.notifier);
    final prev = notifier.snapshot();
    notifier.removeWhere((i) => i.id == requestId);
    try {
      await _repo.cancelRequest(requestId);
    } catch (_) {
      notifier.restore(prev);
      rethrow;
    }
    ref.invalidate(searchUsersControllerProvider);
  }

  Future<void> remove(int userId) async {
    final notifier = ref.read(friendsListControllerProvider.notifier);
    final prev = notifier.snapshot();
    notifier.removeWhere((i) => i.user.id == userId);
    try {
      await _repo.removeFriend(userId);
    } catch (_) {
      notifier.restore(prev);
      rethrow;
    }
    ref.invalidate(searchUsersControllerProvider);
  }

  Future<void> send(int toUserId) async {
    await _repo.sendRequest(toUserId);
    ref.invalidate(outgoingRequestsControllerProvider);
    ref.invalidate(searchUsersControllerProvider);
  }
}
