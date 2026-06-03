// lib/features/achievements/data/achievements_repository.dart
//
// Порт ../frontend/src/features/achievements/api.ts.
//
// ⚠ БЭКА ЕЩЁ НЕТ — веб-api.ts отдаёт мок (Promise.resolve). Повторяем 1:1:
//   fetchCatalog()        → захардкоженный MOCK_CATALOG (5 ачивок).
//   fetchMyAchievements() → [] (пустой, как в вебе).
// Ожидаемые реальные эндпоинты (по комментариям веба):
//   каталог — AchievementSerializer, мои — UserAchievementSerializer
//   (apps/gamification/serializers/achievements.py).
// TODO(backend): реальные эндпоинты achievements (каталог + мои) — заменить мок.
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'achievement_models.dart';

/// Мок-каталог (порядок по `order`). icon_url у всех = null → fallback Trophy.
const List<Achievement> _mockCatalog = [
  Achievement(
    code: 'pioneer',
    name: 'Первооткрыватель',
    description: 'Чек-ины в 5+ разных мест',
    iconUrl: null,
    order: 10,
  ),
  Achievement(
    code: 'critic',
    name: 'Ресторанный критик',
    description: '15+ отзывов с фото',
    iconUrl: null,
    order: 20,
  ),
  Achievement(
    code: 'night_watch',
    name: 'Ночной дозор',
    description: '10+ чек-инов после 00:00',
    iconUrl: null,
    order: 30,
  ),
  Achievement(
    code: 'social_butterfly',
    name: 'Душа компании',
    description: '5+ принятых заявок в друзья',
    iconUrl: null,
    order: 40,
  ),
  Achievement(
    code: 'paparazzi',
    name: 'Папарацци',
    description: '50+ фото и 100+ лайков',
    iconUrl: null,
    order: 50,
  ),
];

class AchievementsRepository {
  const AchievementsRepository();

  /// Каталог ачивок. TODO(backend): реальный GET (AchievementSerializer).
  Future<List<Achievement>> fetchCatalog() async => _mockCatalog;

  /// Мои разблокированные ачивки. TODO(backend): реальный GET
  /// (UserAchievementSerializer). Пока [] — как в вебе.
  Future<List<UserAchievement>> fetchMyAchievements() async =>
      const <UserAchievement>[];
}

final achievementsRepositoryProvider = Provider<AchievementsRepository>((ref) {
  return const AchievementsRepository();
});
