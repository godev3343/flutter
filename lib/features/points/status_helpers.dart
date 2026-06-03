// lib/features/points/status_helpers.dart
//
// Порт ../frontend/src/features/points/status-schema.ts.
// Источник истины для статуса, когда бэк его НЕ прислал (старый кеш):
//   guest(0) → explorer(100) → navigator(500) → insider(2000) → legend(10000).
// `name` совпадает с name_ru бэка (apps/gamification/services/status.py).
import '../auth/data/auth_models.dart';

/// Таблица статусов по убыванию threshold (как в вебе).
const List<UserStatus> _statusTable = [
  UserStatus(code: StatusCode.legend, name: 'Легенда города', threshold: 10000),
  UserStatus(code: StatusCode.insider, name: 'Инсайдер', threshold: 2000),
  UserStatus(
    code: StatusCode.navigator,
    name: 'Навигатор города',
    threshold: 500,
  ),
  UserStatus(code: StatusCode.explorer, name: 'Исследователь', threshold: 100),
  UserStatus(code: StatusCode.guest, name: 'Гость города', threshold: 0),
];

/// Фолбэк-вывод статуса из поинтов, если бэк не прислал поле status.
UserStatus deriveStatusFromPoints(int points) {
  for (final s in _statusTable) {
    if (points >= s.threshold) return s;
  }
  return _statusTable.last; // guest
}

/// Следующий по возрастанию порога статус (для UI «до следующего N поинтов»).
/// Для legend (максимум) → null. Порт getNextStatus из status-schema.ts:
/// _statusTable отсортирован по убыванию threshold → «следующий» это предыдущий
/// элемент.
UserStatus? getNextStatus(StatusCode current) {
  final idx = _statusTable.indexWhere((s) => s.code == current);
  if (idx <= 0) return null; // не найден или legend (idx 0)
  return _statusTable[idx - 1];
}
