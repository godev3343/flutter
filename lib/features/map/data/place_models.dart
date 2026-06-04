// lib/features/map/data/place_models.dart
//
// Модели мест карты. Порт ../frontend/src/features/map/schemas.ts.
// Нормализация на границе (как zod transform в вебе):
//   id(number) → String; {lat,lng} плоско → {location}; category{slug}/category_slug → category;
//   primary_vibe null → calm; vibes[{tag,weight}] → {vibe,weight}; photo → {url, feedUrl};
//   primary_vibe детали = тег с максимальным weight.
// Бэк /api/places/ отдаёт МАССИВ напрямую (pagination_class=None) — оборачиваем.
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/model/vibe.dart';

part 'place_models.freezed.dart';

/// Парсит slug вайба ('calm'...) в [Vibe]. Неизвестный → null.
Vibe? vibeFromSlug(String? slug) {
  if (slug == null) return null;
  for (final v in Vibe.values) {
    if (v.name == slug) return v;
  }
  return null;
}

/// Координата места. Бэк отдаёт lat/lng плоско — собираем в объект.
@freezed
class PlaceLocation with _$PlaceLocation {
  const factory PlaceLocation({required double lat, required double lng}) =
      _PlaceLocation;

  factory PlaceLocation.fromLatLng(dynamic lat, dynamic lng) => PlaceLocation(
        lat: (lat as num?)?.toDouble() ?? 0,
        lng: (lng as num?)?.toDouble() ?? 0,
      );
}

/// Маркер места на карте (PlaceListItemSerializer).
/// Бэк: {id, name, lat, lng, category_slug, primary_vibe, thumb_url}.
@freezed
class PlaceMarker with _$PlaceMarker {
  const factory PlaceMarker({
    required String id,
    @Default('') String name,
    required PlaceLocation location,
    // у мест без вайбов primary_vibe == null → fallback calm (как в вебе).
    @Default(Vibe.calm) Vibe primaryVibe,
    String? category,
    String? thumbUrl,
  }) = _PlaceMarker;

  factory PlaceMarker.fromJson(Map<String, dynamic> json) {
    return PlaceMarker(
      id: json['id']?.toString() ?? '',
      name: (json['name'] ?? '') as String,
      location: PlaceLocation.fromLatLng(json['lat'], json['lng']),
      primaryVibe: vibeFromSlug(json['primary_vibe'] as String?) ?? Vibe.calm,
      category: (json['category'] ?? json['category_slug']) as String?,
      thumbUrl: json['thumb_url'] as String?,
    );
  }
}

/// Вайб места с весом (бэк отдаёт {tag, weight}).
@freezed
class PlaceVibe with _$PlaceVibe {
  const factory PlaceVibe({required Vibe vibe, @Default(0) double weight}) =
      _PlaceVibe;

  static PlaceVibe? fromJson(Map<String, dynamic> json) {
    final vibe = vibeFromSlug((json['tag'] ?? json['vibe']) as String?);
    if (vibe == null) return null;
    return PlaceVibe(
      vibe: vibe,
      weight: (json['weight'] as num?)?.toDouble() ?? 0,
    );
  }
}

/// Фото места (PlacePhotoSerializer: {feed_url, thumb_url}).
/// url — крупная (thumb_url), feedUrl — лента; fallback между ними.
@freezed
class PlacePhoto with _$PlacePhoto {
  const factory PlacePhoto({required String url, String? feedUrl}) = _PlacePhoto;

  factory PlacePhoto.fromJson(Map<String, dynamic> json) {
    final feed = json['feed_url'] as String?;
    final thumb = json['thumb_url'] as String?;
    final url = json['url'] as String?;
    return PlacePhoto(
      url: url ?? feed ?? thumb ?? '',
      feedUrl: feed,
    );
  }
}

/// Детальная карточка места (PlaceDetailSerializer).
@freezed
class PlaceDetail with _$PlaceDetail {
  const factory PlaceDetail({
    required String id,
    @Default('') String name,
    required PlaceLocation location,
    @Default(Vibe.calm) Vibe primaryVibe,
    @Default(<PlaceVibe>[]) List<PlaceVibe> vibes,
    String? category,
    String? address,
    String? hours,
    String? description,
    @Default(<PlacePhoto>[]) List<PlacePhoto> photos,
  }) = _PlaceDetail;

  factory PlaceDetail.fromJson(Map<String, dynamic> json) {
    final vibes = (json['vibes'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(PlaceVibe.fromJson)
        .whereType<PlaceVibe>()
        .toList(growable: false);

    // primary_vibe = тег с максимальным weight (как в вебе).
    PlaceVibe? primary;
    for (final v in vibes) {
      if (primary == null || v.weight > primary.weight) primary = v;
    }

    // category на бэке — объект {slug,...} или строка.
    final rawCategory = json['category'];
    final category = rawCategory is String
        ? rawCategory
        : rawCategory is Map<String, dynamic>
            ? rawCategory['slug'] as String?
            : null;

    // hours: строка hours либо сериализованный hours_json.
    final hoursJson = json['hours_json'];
    final hours = (json['hours'] as String?) ??
        (hoursJson == null
            ? null
            : hoursJson is String
                ? hoursJson
                : hoursJson.toString());

    return PlaceDetail(
      id: json['id']?.toString() ?? '',
      name: (json['name'] ?? '') as String,
      location: PlaceLocation.fromLatLng(json['lat'], json['lng']),
      primaryVibe: primary?.vibe ?? Vibe.calm,
      vibes: vibes,
      category: category,
      address: json['address'] as String?,
      hours: hours,
      description: json['description'] as String?,
      photos: (json['photos'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>()
          .map(PlacePhoto.fromJson)
          .toList(growable: false),
    );
  }
}
