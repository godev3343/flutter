// lib/features/achievements/application/achievements_controller.dart
//
// Объединяет каталог + мои ачивки в List<AchievementWithStatus>
// (порт ../frontend/src/features/achievements/hooks/use-achievements.ts).
//
// В вебе — useQueries (2 параллельных запроса), merge по `code` (Map для O(1)):
// unlocked_at = unlockedByCode.get(code) ?? null. Порядок — как пришёл с бэка
// (бэк сортирует по order). Оба запроса enabled: Boolean(accessToken).
//
// Гейт по авторизации: ждём AuthAuthenticated (как в вебе enabled по токену).
// Хотя сейчас каталог — публичный мок, повторяем контракт веба.
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_controller.dart';
import '../data/achievement_models.dart';
import '../data/achievements_repository.dart';

part 'achievements_controller.g.dart';

/// Объединённый список достижений с флагом получения.
/// Возвращает пустой список, пока юзер не авторизован (gate по accessToken).
@riverpod
Future<List<AchievementWithStatus>> achievements(AchievementsRef ref) async {
  final auth = ref.watch(authControllerProvider);
  // gate: грузим только для авторизованного юзера (≈ enabled: Boolean(token)).
  if (auth is! AuthAuthenticated) return const <AchievementWithStatus>[];

  final repo = ref.watch(achievementsRepositoryProvider);
  final results = await Future.wait([
    repo.fetchCatalog(),
    repo.fetchMyAchievements(),
  ]);
  final catalog = results[0] as List<Achievement>;
  final mine = results[1] as List<UserAchievement>;

  // map по code для O(1) lookup даты разблокировки.
  final unlockedByCode = <String, String>{
    for (final ua in mine) ua.achievement.code: ua.unlockedAt,
  };

  return [
    for (final a in catalog)
      AchievementWithStatus(achievement: a, unlockedAt: unlockedByCode[a.code]),
  ];
}
