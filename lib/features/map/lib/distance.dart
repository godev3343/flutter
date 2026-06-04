// lib/features/map/lib/distance.dart
//
// Порт ../frontend/src/features/map/lib/distance.ts.
// Haversine для UX-проверки 100м-радиуса чек-ина. Финальную валидацию делает бэк.
import 'dart:math' as math;

/// Радиус чек-ина в метрах (web CHECKIN_RADIUS_METERS).
const double kCheckinRadiusMeters = 100;

/// Расстояние между двумя точками (градусы) в метрах.
double haversineMeters({
  required double lat1,
  required double lng1,
  required double lat2,
  required double lng2,
}) {
  const r = 6371000.0;
  double toRad(double deg) => deg * math.pi / 180;
  final dLat = toRad(lat2 - lat1);
  final dLng = toRad(lng2 - lng1);
  final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.sin(dLng / 2) *
          math.sin(dLng / 2) *
          math.cos(toRad(lat1)) *
          math.cos(toRad(lat2));
  return 2 * r * math.asin(math.min(1, math.sqrt(a)));
}
