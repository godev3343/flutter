// lib/features/friends/data/friends_repository.dart
//
// Тонкая обёртка над dio. Эндпоинты 1:1 с ../frontend/src/features/friends/api.ts:
//   GET    /api/users/search?q=                  paginated(UserSearchResult)
//   GET    /api/friends                          paginated(FriendListItem — плоский User)
//   GET    /api/friends/requests/incoming        paginated(IncomingRequest)
//   GET    /api/friends/requests/outgoing        paginated(OutgoingRequest)
//   POST   /api/friends/requests                 {id, status}
//   POST   /api/friends/requests/{id}/accept     {id, status}
//   POST   /api/friends/requests/{id}/decline    204
//   DELETE /api/friends/requests/{id}            204 (cancel outgoing)
//   DELETE /api/friends/{user_id}                204 (remove friend)
//
// NB: пути БЕЗ trailing slash (social/urls.py) — НЕ добавляем слеш, иначе 404.
// friends/search используют LimitOffsetPagination — курсор в next-URL это offset.
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'friends_models.dart';

class FriendsRepository {
  FriendsRepository(this._dio);

  final Dio _dio;

  /// GET /api/users/{id} — профиль чужого юзера (UserPublicSerializer).
  /// Порт fetchUserProfile из api.ts. Без trailing slash.
  Future<UserProfile> fetchUserProfile(int id) async {
    final res = await _dio.get<Map<String, dynamic>>('/api/users/$id');
    return UserProfile.fromApi(res.data!);
  }

  Future<Paginated<PublicUser>> searchUsers(String query, [String? cursor]) async {
    final params = <String, dynamic>{'q': query};
    if (cursor != null) params['offset'] = cursor;
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/users/search',
      queryParameters: params,
    );
    return Paginated.fromJson(res.data!, PublicUser.fromApi);
  }

  Future<Paginated<Friendship>> fetchFriends([String? cursor]) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/friends',
      queryParameters: cursor != null ? {'offset': cursor} : null,
    );
    return Paginated.fromJson(res.data!, Friendship.fromFriendItem);
  }

  Future<Paginated<Friendship>> fetchIncoming([String? cursor]) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/friends/requests/incoming',
      queryParameters: cursor != null ? {'offset': cursor} : null,
    );
    return Paginated.fromJson(res.data!, Friendship.fromIncoming);
  }

  Future<Paginated<Friendship>> fetchOutgoing([String? cursor]) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/friends/requests/outgoing',
      queryParameters: cursor != null ? {'offset': cursor} : null,
    );
    return Paginated.fromJson(res.data!, Friendship.fromOutgoing);
  }

  Future<void> sendRequest(int toUserId) =>
      _dio.post<void>('/api/friends/requests', data: {'to_user_id': toUserId});

  Future<void> acceptRequest(int requestId) =>
      _dio.post<void>('/api/friends/requests/$requestId/accept');

  Future<void> declineRequest(int requestId) =>
      _dio.post<void>('/api/friends/requests/$requestId/decline');

  Future<void> cancelRequest(int requestId) =>
      _dio.delete<void>('/api/friends/requests/$requestId');

  Future<void> removeFriend(int userId) =>
      _dio.delete<void>('/api/friends/$userId');
}

final friendsRepositoryProvider = Provider<FriendsRepository>((ref) {
  return FriendsRepository(ref.watch(apiClientProvider).dio);
});

/// Извлекает `offset`-курсор из next-URL DRF LimitOffsetPagination.
/// Порт extractCursor из hooks.ts (там парсят `cursor`; friends отдаёт offset).
String? extractOffset(String? url) {
  if (url == null || url.isEmpty) return null;
  return Uri.tryParse(url)?.queryParameters['offset'];
}
