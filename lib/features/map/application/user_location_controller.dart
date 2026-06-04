// lib/features/map/application/user_location_controller.dart
//
// Геопозиция пользователя (порт ../frontend/src/features/map/hooks/use-user-location.ts).
// navigator.geolocation → geolocator. Статусы idle/requesting/granted/denied/error.
// Здесь координаты только реальные (GPS) — fallback на Астану делает вызывающий
// (карточка места), чек-ин же требует именно реальные координаты (strict).
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_location_controller.g.dart';

/// Центр Астаны (web ASTANA_CENTER) — fallback для карточки места.
const double kAstanaLat = 51.169;
const double kAstanaLng = 71.449;

enum UserLocationStatus { idle, requesting, granted, denied, error }

class UserLocationState {
  const UserLocationState({
    this.status = UserLocationStatus.idle,
    this.lat,
    this.lng,
  });

  final UserLocationStatus status;
  final double? lat;
  final double? lng;

  bool get hasCoords => lat != null && lng != null;
}

@riverpod
class UserLocationController extends _$UserLocationController {
  @override
  UserLocationState build() => const UserLocationState();

  /// Запросить геопозицию. Идемпотентно при повторном тапе «Повторить».
  Future<void> request() async {
    state = const UserLocationState(status: UserLocationStatus.requesting);

    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        state = const UserLocationState(status: UserLocationStatus.error);
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        state = const UserLocationState(status: UserLocationStatus.denied);
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 8),
        ),
      );
      state = UserLocationState(
        status: UserLocationStatus.granted,
        lat: pos.latitude,
        lng: pos.longitude,
      );
    } catch (_) {
      state = const UserLocationState(status: UserLocationStatus.error);
    }
  }
}
