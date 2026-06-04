// lib/features/events/data/event_models.dart
//
// Модели афиши. Порт ../frontend/src/features/events/schemas.ts.
// Бэк отдаёт МИНИМУМ (list: id,title,starts_at,ends_at,cover_url,place,location;
// detail: + description, created_at). UI ждёт БОЛЬШЕ — недостающие поля
// optional с дефолтами (как zod optional+default в вебе):
//   organizer → «Без организатора», vibes → [], attendees_count → {0,0}.
// Нормализация на границе (как zod transform):
//   id(number) → String; cover_url '' → null;
//   attendees_count: number → {going, interested:0} (бэк отдаёт только going).
// DRF LimitOffsetPagination: {count, next, previous, results}.
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/model/vibe.dart';

part 'event_models.freezed.dart';

/// Парсит slug вайба ('calm'...) в [Vibe]. Неизвестный → null (отбрасываем).
Vibe? vibeFromSlug(String? slug) {
  if (slug == null) return null;
  for (final v in Vibe.values) {
    if (v.name == slug) return v;
  }
  return null;
}

List<Vibe> _vibesFromJson(dynamic raw) {
  if (raw is! List) return const [];
  return raw
      .map((e) => vibeFromSlug(e as String?))
      .whereType<Vibe>()
      .toList(growable: false);
}

String? _coverUrl(dynamic raw) {
  final s = raw as String?;
  return (s != null && s.isNotEmpty) ? s : null;
}

/// Счётчик участников. Бэк сейчас отдаёт `attendees_count: <number>`
/// (только going). Когда добавят interested — начнёт отдавать объект.
/// Принимаем оба варианта, нормализуем в {going, interested}.
@freezed
class AttendeesCount with _$AttendeesCount {
  const factory AttendeesCount({
    @Default(0) int going,
    @Default(0) int interested,
  }) = _AttendeesCount;

  factory AttendeesCount.fromJson(dynamic raw) {
    if (raw is num) return AttendeesCount(going: raw.toInt());
    if (raw is Map<String, dynamic>) {
      return AttendeesCount(
        going: (raw['going'] as num?)?.toInt() ?? 0,
        interested: (raw['interested'] as num?)?.toInt() ?? 0,
      );
    }
    return const AttendeesCount();
  }
}

/// Мини-место внутри события — бэк отдаёт {id, name}.
@freezed
class EventPlace with _$EventPlace {
  const factory EventPlace({
    required String id,
    @Default('') String name,
  }) = _EventPlace;

  factory EventPlace.fromJson(Map<String, dynamic> json) {
    return EventPlace(
      id: json['id']?.toString() ?? '',
      name: (json['name'] ?? '') as String,
    );
  }
}

/// Организатор события (detail). Дефолт — «Без организатора».
@freezed
class EventOrganizer with _$EventOrganizer {
  const factory EventOrganizer({
    @Default('0') String id,
    @Default('Без организатора') String displayName,
    String? avatarUrl,
  }) = _EventOrganizer;

  factory EventOrganizer.fromJson(Map<String, dynamic> json) {
    return EventOrganizer(
      id: json['id']?.toString() ?? '0',
      displayName: (json['display_name'] ?? 'Без организатора') as String,
      avatarUrl: json['avatar_url'] as String?,
    );
  }
}

/// Участник из числа друзей (detail attendance).
@freezed
class FriendAttendance with _$FriendAttendance {
  const factory FriendAttendance({
    required String id,
    @Default('') String displayName,
    String? avatarUrl,
  }) = _FriendAttendance;

  factory FriendAttendance.fromJson(Map<String, dynamic> json) {
    final user = (json['user'] as Map<String, dynamic>?) ?? const {};
    return FriendAttendance(
      id: user['id']?.toString() ?? '',
      displayName: (user['display_name'] ?? '') as String,
      avatarUrl: user['avatar_url'] as String?,
    );
  }
}

/// Карточка события для списка/маркера (EventMarker в вебе).
@freezed
class EventMarker with _$EventMarker {
  const factory EventMarker({
    required String id,
    @Default('') String title,
    @Default('') String startsAt,
    String? endsAt,
    String? coverUrl,
    EventPlace? place,
    @Default(<Vibe>[]) List<Vibe> vibes,
    String? price,
    @Default(AttendeesCount()) AttendeesCount attendeesCount,
    // Координаты для маркера на карте (бэк отдаёт `location` в списке).
    double? lat,
    double? lng,
  }) = _EventMarker;

  /// Есть ли валидные координаты для отрисовки на карте (не 0,0).
  const EventMarker._();
  bool get hasLocation =>
      lat != null && lng != null && !(lat == 0 && lng == 0);

  factory EventMarker.fromJson(Map<String, dynamic> json) {
    final loc = json['location'] as Map<String, dynamic>?;
    return EventMarker(
      id: json['id']?.toString() ?? '',
      title: (json['title'] ?? '') as String,
      startsAt: (json['starts_at'] ?? '') as String,
      endsAt: json['ends_at'] as String?,
      coverUrl: _coverUrl(json['cover_url']),
      place: json['place'] != null
          ? EventPlace.fromJson(json['place'] as Map<String, dynamic>)
          : null,
      vibes: _vibesFromJson(json['vibes']),
      price: json['price'] as String?,
      attendeesCount: json.containsKey('attendees_count')
          ? AttendeesCount.fromJson(json['attendees_count'])
          : const AttendeesCount(),
      lat: (loc?['lat'] as num?)?.toDouble(),
      lng: (loc?['lng'] as num?)?.toDouble(),
    );
  }
}

/// Детальная карточка события (EventDetail в вебе).
@freezed
class EventDetail with _$EventDetail {
  const factory EventDetail({
    required String id,
    @Default('') String title,
    @Default('') String startsAt,
    String? endsAt,
    String? coverUrl,
    EventPlace? place,
    String? description,
    @Default(<Vibe>[]) List<Vibe> vibes,
    String? price,
    @Default(AttendeesCount()) AttendeesCount attendeesCount,
    @Default(EventOrganizer()) EventOrganizer organizer,
    String? url,
    @Default(false) bool isGoing,
    @Default(<FriendAttendance>[]) List<FriendAttendance> friendsAttending,
  }) = _EventDetail;

  factory EventDetail.fromJson(Map<String, dynamic> json) {
    return EventDetail(
      id: json['id']?.toString() ?? '',
      title: (json['title'] ?? '') as String,
      startsAt: (json['starts_at'] ?? '') as String,
      endsAt: json['ends_at'] as String?,
      coverUrl: _coverUrl(json['cover_url']),
      place: json['place'] != null
          ? EventPlace.fromJson(json['place'] as Map<String, dynamic>)
          : null,
      description: json['description'] as String?,
      vibes: _vibesFromJson(json['vibes']),
      price: json['price'] as String?,
      attendeesCount: json.containsKey('attendees_count')
          ? AttendeesCount.fromJson(json['attendees_count'])
          : const AttendeesCount(),
      organizer: json['organizer'] != null
          ? EventOrganizer.fromJson(json['organizer'] as Map<String, dynamic>)
          : const EventOrganizer(),
      url: json['url'] as String?,
      isGoing: json['is_going'] as bool? ?? false,
      friendsAttending: (json['friends_attending'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>()
          .map(FriendAttendance.fromJson)
          .toList(),
    );
  }
}

/// Ответ GET/POST/DELETE /api/events/{id}/attendance/.
@freezed
class AttendanceState with _$AttendanceState {
  const factory AttendanceState({
    @Default(false) bool isGoing,
    @Default(0) int attendeesCount,
    @Default(<FriendAttendance>[]) List<FriendAttendance> friendsAttending,
  }) = _AttendanceState;

  factory AttendanceState.fromJson(Map<String, dynamic> json) {
    return AttendanceState(
      isGoing: json['is_going'] as bool? ?? false,
      attendeesCount: (json['attendees_count'] as num?)?.toInt() ?? 0,
      friendsAttending: (json['friends_attending'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>()
          .map(FriendAttendance.fromJson)
          .toList(),
    );
  }
}

/// Страница LimitOffsetPagination: {count, next, previous, results}.
@freezed
class EventsPage with _$EventsPage {
  const factory EventsPage({
    int? count,
    String? next,
    String? previous,
    @Default(<EventMarker>[]) List<EventMarker> results,
  }) = _EventsPage;

  factory EventsPage.fromJson(Map<String, dynamic> json) {
    return EventsPage(
      count: (json['count'] as num?)?.toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>()
          .map(EventMarker.fromJson)
          .toList(),
    );
  }
}
