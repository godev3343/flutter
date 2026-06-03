// lib/features/reviews/data/reviews_repository.dart
//
// Тонкая обёртка над dio. Эндпоинты 1:1 с ../frontend/src/features/reviews/api.ts:
//   GET    /api/places/{id}/reviews            paginated(Review) — LimitOffset
//   POST   /api/places/{id}/reviews            Review (201)
//   PATCH  /api/reviews/{id}                   Review
//   DELETE /api/reviews/{id}                   204
//   POST   /api/reviews/{id}/like              {likes_count, is_liked, result}
//   DELETE /api/reviews/{id}/like              {likes_count, is_liked}
//
// NB: пути БЕЗ trailing slash (apps/reviews/urls.py) — иначе 404.
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'review_models.dart';

const int reviewsPageLimit = 20;

class ReviewsRepository {
  ReviewsRepository(this._dio);

  final Dio _dio;

  /// GET список отзывов места. LimitOffsetPagination (не cursor).
  /// offset — числовой (из next-URL), limit по умолчанию 20.
  Future<ReviewsPage> fetchPlaceReviews(
    int placeId, {
    int? offset,
    int limit = reviewsPageLimit,
  }) async {
    final params = <String, dynamic>{'limit': limit};
    if (offset != null) params['offset'] = offset;
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/places/$placeId/reviews',
      queryParameters: params,
    );
    return ReviewsPage.fromJson(res.data!);
  }

  Future<Review> createReview(
    int placeId, {
    required int rating,
    String text = '',
    String? photoKey,
  }) async {
    final input = CreateReviewInput(rating: rating, text: text, photoKey: photoKey);
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/places/$placeId/reviews',
      data: input.toJson(),
    );
    return Review.fromJson(res.data!);
  }

  /// PATCH частичный. photo_key различает «не передан» vs null (удалить фото) —
  /// передавай готовый [UpdateReviewInput] (см. его конструкторы/sentinel).
  Future<Review> updateReview(String reviewId, UpdateReviewInput input) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      '/api/reviews/$reviewId',
      data: input.toJson(),
    );
    return Review.fromJson(res.data!);
  }

  Future<void> deleteReview(String reviewId) =>
      _dio.delete<void>('/api/reviews/$reviewId');

  Future<LikeResponse> likeReview(String reviewId) async {
    final res =
        await _dio.post<Map<String, dynamic>>('/api/reviews/$reviewId/like');
    return LikeResponse.fromJson(res.data!);
  }

  Future<LikeResponse> unlikeReview(String reviewId) async {
    final res =
        await _dio.delete<Map<String, dynamic>>('/api/reviews/$reviewId/like');
    return LikeResponse.fromJson(res.data!);
  }
}

final reviewsRepositoryProvider = Provider<ReviewsRepository>((ref) {
  return ReviewsRepository(ref.watch(apiClientProvider).dio);
});

/// Извлекает числовой `offset` из next-URL DRF LimitOffsetPagination
/// (порт extractOffset из use-place-reviews.ts: searchParams.offset,
/// fallback regex /[?&]offset=(\d+)/).
int? extractReviewsOffset(String? url) {
  if (url == null || url.isEmpty) return null;
  final fromQuery = Uri.tryParse(url)?.queryParameters['offset'];
  if (fromQuery != null) return int.tryParse(fromQuery);
  final m = RegExp(r'[?&]offset=(\d+)').firstMatch(url);
  return m != null ? int.tryParse(m.group(1)!) : null;
}
