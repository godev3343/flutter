// lib/features/events/data/events_repository.dart
//
// Тонкая обёртка над dio. Эндпоинты 1:1 с ../frontend/src/features/events/api.ts:
//   GET    /api/events/                   — афиша (LimitOffsetPagination)
//   GET    /api/events/{id}/              — деталь события
//   GET    /api/events/{id}/attendance/   — состояние «иду» для текущего юзера
//   POST   /api/events/{id}/attendance/   — отметить «иду» (идемпотентно)
//   DELETE /api/events/{id}/attendance/   — отменить (идемпотентно)
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'event_models.dart';

/// Диапазон дат афиши. null → пресет «Все» (без фильтра).
class EventDateRange {
  const EventDateRange({required this.from, required this.to});

  final String from;
  final String to;
}

class EventsRepository {
  EventsRepository(this._dio);

  final Dio _dio;

  /// Афиша как лента (без bbox). `vibes` — slug'и вайбов; `date` — диапазон
  /// (null = «Все»); `offset` — значение query-param `offset` из next-URL.
  Future<EventsPage> fetchEvents({
    List<String> vibes = const [],
    EventDateRange? date,
    String? offset,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/events/',
      queryParameters: {
        if (vibes.isNotEmpty) 'vibes': vibes,
        if (date != null) 'from': date.from,
        if (date != null) 'to': date.to,
        'offset': ?offset,
      },
    );
    return EventsPage.fromJson(res.data!);
  }

  /// События в видимой области карты (≈ useEvents(bbox, vibes) из веба).
  /// `bbox` — CSV lng_min,lat_min,lng_max,lat_max; `vibes` — slug'и (CSV append).
  /// Возвращает только маркеры (results); пагинацию на карте не листаем.
  Future<List<EventMarker>> fetchEventsByBbox({
    required String bbox,
    List<String> vibes = const [],
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/events/',
      queryParameters: {
        'bbox': bbox,
        if (vibes.isNotEmpty) 'vibes': vibes,
      },
    );
    return EventsPage.fromJson(res.data!).results;
  }

  Future<EventDetail> fetchEventDetail(String id) async {
    final res = await _dio.get<Map<String, dynamic>>('/api/events/$id/');
    return EventDetail.fromJson(res.data!);
  }

  Future<AttendanceState> fetchAttendance(String eventId) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/events/$eventId/attendance/',
    );
    return AttendanceState.fromJson(res.data!);
  }

  /// POST — отметить «иду». Идемпотентно.
  Future<AttendanceState> markGoing(String eventId) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/events/$eventId/attendance/',
    );
    return AttendanceState.fromJson(res.data!);
  }

  /// DELETE — отменить. Идемпотентно.
  Future<AttendanceState> cancelAttendance(String eventId) async {
    final res = await _dio.delete<Map<String, dynamic>>(
      '/api/events/$eventId/attendance/',
    );
    return AttendanceState.fromJson(res.data!);
  }
}

final eventsRepositoryProvider = Provider<EventsRepository>((ref) {
  return EventsRepository(ref.watch(apiClientProvider).dio);
});

/// Извлекает `offset`-курсор из next-URL DRF LimitOffsetPagination.
/// Порт extractCursor из api.ts (бэк events отдаёт offset, не cursor).
String? extractEventsOffset(String? url) {
  if (url == null || url.isEmpty) return null;
  return Uri.tryParse(url)?.queryParameters['offset'];
}
