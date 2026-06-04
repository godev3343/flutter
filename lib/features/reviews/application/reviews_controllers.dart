// lib/features/reviews/application/reviews_controllers.dart
//
// Riverpod-провайдеры фичи «Отзывы места». Порт ../frontend/src/features/reviews/hooks/*.
//   PlaceReviews(placeId)  — инфинит-список (≈ usePlaceReviews / useInfiniteQuery,
//                            offset в next-URL, первая загрузка limit=20).
//   ReviewsActions(placeId)— мутации create/update/delete + оптимистичный лайк
//                            (≈ use-create/update/delete/like-review).
//
// Оптимистичный лайк патчит item прямо в PlaceReviews(placeId): is_liked = !,
// likes_count ±1 (мгновенный отклик); на ошибку rollback из снапшота; на settle
// (и успех, и ошибка) — invalidate PlaceReviews(placeId): рефетч с сервера как
// единственный источник истины (бэк = source of truth, закрывает гонку двойного
// тапа и параллельные лайки других пользователей).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../map/application/place_detail_controller.dart';
import '../data/review_models.dart';
import '../data/reviews_repository.dart';

part 'reviews_controllers.g.dart';

/// Накопленное состояние инфинит-списка отзывов места.
class PlaceReviewsState {
  const PlaceReviewsState({
    required this.items,
    required this.count,
    required this.nextOffset,
    this.isFetchingNext = false,
    this.hasNextError = false,
  });

  final List<Review> items;

  /// Общее число отзывов (data.pages[0].count в вебе → заголовок секции).
  final int count;

  /// offset следующей страницы (из next-URL); null → больше страниц нет.
  final int? nextOffset;
  final bool isFetchingNext;

  /// Догрузка упала — ждём ручного retry, не молотим API на каждый тап.
  final bool hasNextError;

  bool get hasMore => nextOffset != null;

  PlaceReviewsState copyWith({
    List<Review>? items,
    int? count,
    int? nextOffset,
    bool clearNextOffset = false,
    bool? isFetchingNext,
    bool? hasNextError,
  }) {
    return PlaceReviewsState(
      items: items ?? this.items,
      count: count ?? this.count,
      nextOffset: clearNextOffset ? null : (nextOffset ?? this.nextOffset),
      isFetchingNext: isFetchingNext ?? this.isFetchingNext,
      hasNextError: hasNextError ?? this.hasNextError,
    );
  }
}

@riverpod
class PlaceReviews extends _$PlaceReviews {
  ReviewsRepository get _repo => ref.read(reviewsRepositoryProvider);

  @override
  Future<PlaceReviewsState> build(int placeId) async {
    final page = await _repo.fetchPlaceReviews(placeId, limit: reviewsPageLimit);
    return PlaceReviewsState(
      items: page.results,
      count: page.count,
      nextOffset: extractReviewsOffset(page.next),
    );
  }

  /// Догрузка следующей страницы (≈ fetchNextPage). Идемпотентна.
  Future<void> fetchNext() async {
    final current = state.valueOrNull;
    if (current == null ||
        !current.hasMore ||
        current.isFetchingNext ||
        current.hasNextError) {
      return;
    }
    state = AsyncData(current.copyWith(isFetchingNext: true));
    try {
      final page = await _repo.fetchPlaceReviews(
        placeId,
        offset: current.nextOffset,
        limit: reviewsPageLimit,
      );
      state = AsyncData(
        PlaceReviewsState(
          items: [...current.items, ...page.results],
          count: page.count,
          nextOffset: extractReviewsOffset(page.next),
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(isFetchingNext: false, hasNextError: true),
      );
    }
  }

  /// Алиас под нейминг ТЗ («Показать ещё» → loadMore).
  Future<void> loadMore() => fetchNext();

  /// Повторить догрузку после ошибки.
  void retryNext() {
    final current = state.valueOrNull;
    if (current == null || !current.hasNextError) return;
    state = AsyncData(current.copyWith(hasNextError: false));
    fetchNext();
  }

  // --- Внутренние помощники для оптимистичных мутаций ---------------------

  /// Снимок текущего стейта для отката (≈ onMutate ctx).
  PlaceReviewsState? snapshot() => state.valueOrNull;

  /// Восстановление снимка при ошибке (≈ onError → setQueryData).
  void restore(PlaceReviewsState? snap) {
    if (snap != null) state = AsyncData(snap);
  }

  /// Патчит один отзыв по id (для оптимистичного лайка / settle с сервера).
  void patchReview(String id, Review Function(Review) patch) {
    final current = state.valueOrNull;
    if (current == null) return;
    final idx = current.items.indexWhere((r) => r.id == id);
    if (idx == -1) return;
    final items = [...current.items];
    items[idx] = patch(items[idx]);
    state = AsyncData(current.copyWith(items: items));
  }
}

/// Мутации над отзывами места + оптимистичный лайк.
/// Порт use-create/update/delete/like-review. placeId — параметр семейства
/// (как placeId в конструкторе хуков; для лайка он же нужен под инвалидацию).
@riverpod
class ReviewsActions extends _$ReviewsActions {
  @override
  void build(int placeId) {}

  ReviewsRepository get _repo => ref.read(reviewsRepositoryProvider);

  PlaceReviews get _list =>
      ref.read(placeReviewsProvider(placeId).notifier);

  /// Создать отзыв. После успеха перезагружаем список места.
  /// (≈ useCreateReview: invalidate reviewsKeys.place + mapKeys.place.)
  Future<Review> create({
    required int rating,
    String text = '',
    String? photoKey,
  }) async {
    final review = await _repo.createReview(
      placeId,
      rating: rating,
      text: text,
      photoKey: photoKey,
    );
    ref.invalidate(placeReviewsProvider(placeId));
    // Рейтинг места в карточке (PlaceDetail) пересчитывается на бэке — рефетчим.
    ref.invalidate(placeDetailProvider(placeId.toString()));
    return review;
  }

  /// Обновить отзыв (частично). [input] несёт sentinel для photo_key.
  /// После успеха перезагружаем список. (≈ useUpdateReview.)
  Future<Review> update(String reviewId, UpdateReviewInput input) async {
    final review = await _repo.updateReview(reviewId, input);
    ref.invalidate(placeReviewsProvider(placeId));
    return review;
  }

  /// Удалить отзыв. После успеха перезагружаем список места.
  /// (≈ useDeleteReview: invalidate reviewsKeys.place + mapKeys.place.)
  Future<void> delete(String reviewId) async {
    await _repo.deleteReview(reviewId);
    ref.invalidate(placeReviewsProvider(placeId));
    ref.invalidate(placeDetailProvider(placeId.toString()));
  }

  /// Оптимистичный лайк/анлайк (порт use-like-review).
  /// onMutate: optimistic-патч флага и счётчика; onError: rollback из снапшота;
  /// onSettled (finally): invalidate — рефетч с сервера как source of truth.
  Future<void> toggleLike(String reviewId, {required bool isLiked}) async {
    final list = _list;
    final prev = list.snapshot();

    // onMutate: оптимистичный патч — инвертируем флаг и ±1 к счётчику (≥0).
    list.patchReview(
      reviewId,
      (r) {
        final next = r.likesCount + (isLiked ? -1 : 1);
        return r.copyWith(
          isLiked: !isLiked,
          likesCount: next < 0 ? 0 : next,
        );
      },
    );

    try {
      if (isLiked) {
        await _repo.unlikeReview(reviewId);
      } else {
        await _repo.likeReview(reviewId);
      }
    } catch (_) {
      // onError: откат к снапшоту.
      list.restore(prev);
    } finally {
      // onSettled: рефетч с сервера — единственный источник истины,
      // закрывает гонку при конкурентных запросах.
      ref.invalidate(placeReviewsProvider(placeId));
    }
  }
}
