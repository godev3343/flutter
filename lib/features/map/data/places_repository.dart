// lib/features/map/data/places_repository.dart
//
// Тонкая обёртка над dio. Эндпоинты 1:1 с ../frontend/src/features/map/api.ts:
//   GET /api/places/?bbox=lng_min,lat_min,lng_max,lat_max&vibe=calm,active
//   GET /api/places/{id}/
// Бэк (EPIC 5): vibe — query-param 'vibe' (CSV-список), trailing slash обязателен.
// bbox округляем до 3 знаков — попадаем в Redis-кеш бэка (cache.py те же 3 знака).
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/model/vibe.dart';
import '../../../core/network/api_client.dart';
import 'place_models.dart';

/// Bbox карты: [lngMin, latMin, lngMax, latMax].
class Bbox {
  const Bbox(this.lngMin, this.latMin, this.lngMax, this.latMax);

  final double lngMin;
  final double latMin;
  final double lngMax;
  final double latMax;

  static double _round(double n) => (n * 1000).round() / 1000;

  /// CSV для query-param `bbox`, округлённый до 3 знаков (под кеш бэка).
  String toQuery() =>
      '${_round(lngMin)},${_round(latMin)},${_round(lngMax)},${_round(latMax)}';

  @override
  bool operator ==(Object other) =>
      other is Bbox &&
      _round(lngMin) == Bbox._round(other.lngMin) &&
      _round(latMin) == Bbox._round(other.latMin) &&
      _round(lngMax) == Bbox._round(other.lngMax) &&
      _round(latMax) == Bbox._round(other.latMax);

  @override
  int get hashCode =>
      Object.hash(_round(lngMin), _round(latMin), _round(lngMax), _round(latMax));
}

class PlacesRepository {
  PlacesRepository(this._dio);

  final Dio _dio;

  /// Маркеры мест в видимой области. `vibes` пустой → без фильтра.
  Future<List<PlaceMarker>> fetchPlaces(Bbox bbox, Set<Vibe> vibes) async {
    final res = await _dio.get<dynamic>(
      '/api/places/',
      queryParameters: {
        'bbox': bbox.toQuery(),
        if (vibes.isNotEmpty) 'vibe': vibes.map((v) => v.name).join(','),
      },
    );
    final data = res.data;
    // Бэк отдаёт массив напрямую; на случай пагинации поддерживаем {results}.
    final list = data is List
        ? data
        : (data is Map<String, dynamic> ? data['results'] as List? : null) ??
            const [];
    return list
        .cast<Map<String, dynamic>>()
        .map(PlaceMarker.fromJson)
        .toList(growable: false);
  }

  Future<PlaceDetail> fetchPlaceDetail(String id) async {
    final res = await _dio.get<Map<String, dynamic>>('/api/places/$id/');
    return PlaceDetail.fromJson(res.data!);
  }
}

final placesRepositoryProvider = Provider<PlacesRepository>((ref) {
  return PlacesRepository(ref.watch(apiClientProvider).dio);
});
