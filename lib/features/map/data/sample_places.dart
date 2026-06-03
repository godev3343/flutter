// lib/features/map/data/sample_places.dart
//
// Временные демо-данные для карты: ~30 точек вокруг центра Астаны, каждой
// назначен вайб (цвет — из app_colors.dart). Раскладка детерминирована.
// TODO-замена не нужна — это заглушка до переноса places-API с ../frontend;
// тогда здесь появится репозиторий и модель PlaceMarker (freezed).
import 'dart:math' as math;

import '../../../core/theme/app_colors.dart';

class SamplePlace {
  const SamplePlace(this.lat, this.lng, this.vibe);
  final double lat;
  final double lng;
  final Vibe vibe;
}

/// Центр — Астана (как ASTANA_CENTER в ../frontend).
const double astanaLat = 51.169;
const double astanaLng = 71.449;

/// 30 точек по спирали (золотой угол) вокруг центра, радиус до ~0.05°.
final List<SamplePlace> samplePlaces = List<SamplePlace>.generate(30, (i) {
  final angle = i * 2.39996; // золотой угол — равномерное распределение
  final radius = 0.004 + (i / 30) * 0.045;
  final lat = astanaLat + radius * math.cos(angle);
  final lng = astanaLng + radius * math.sin(angle) * 1.6; // долгота «шире»
  return SamplePlace(lat, lng, Vibe.values[i % Vibe.values.length]);
});
