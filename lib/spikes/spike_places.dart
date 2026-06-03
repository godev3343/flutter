// lib/spikes/spike_places.dart
//
// Общие тестовые данные для обоих map-спайков: ~30 точек вокруг центра Астаны,
// каждой назначен вайб (цвет берётся из app_colors.dart). Детерминировано —
// чтобы оба прототипа показывали идентичную раскладку для честного сравнения.
import 'dart:math' as math;

import '../core/theme/app_colors.dart';

class SpikePlace {
  const SpikePlace(this.lat, this.lng, this.vibe);
  final double lat;
  final double lng;
  final Vibe vibe;
}

/// Центр — Астана (как ASTANA_CENTER в ../frontend).
const double astanaLat = 51.169;
const double astanaLng = 71.449;

/// 30 точек по спирали (золотой угол) вокруг центра, радиус до ~0.05°.
final List<SpikePlace> spikePlaces = List<SpikePlace>.generate(30, (i) {
  final angle = i * 2.39996; // золотой угол, равномерное распределение
  final radius = 0.004 + (i / 30) * 0.045;
  final lat = astanaLat + radius * math.cos(angle);
  final lng = astanaLng + radius * math.sin(angle) * 1.6; // долгота на этой широте «шире»
  return SpikePlace(lat, lng, Vibe.values[i % Vibe.values.length]);
});
