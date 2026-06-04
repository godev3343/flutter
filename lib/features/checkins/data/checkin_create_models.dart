// lib/features/checkins/data/checkin_create_models.dart
//
// Результат POST /api/checkins/ (порт ../frontend/src/features/checkins/schemas.ts
// в части points_delta / unlocked_achievements). Сам CheckIn здесь не нужен —
// после успеха инвалидируем ленты; важны только дельта поинтов и ачивки для тостов.
// Plain-класс (без freezed): несёт нормализацию ачивок (name из разных полей).

/// Разблокированная ачивка из ответа чек-ина (achievementMiniSchema: code, name).
class UnlockedAchievement {
  const UnlockedAchievement({required this.code, required this.name});

  final String code;
  final String name;

  factory UnlockedAchievement.fromJson(Map<String, dynamic> j) =>
      UnlockedAchievement(
        code: (j['code'] ?? '') as String,
        name: (j['name'] ?? '') as String,
      );
}

class CreateCheckinResult {
  const CreateCheckinResult({
    this.pointsDelta,
    this.unlockedAchievements = const [],
  });

  /// Бэк может не отдать points_delta — тогда null (тост не показываем).
  final int? pointsDelta;
  final List<UnlockedAchievement> unlockedAchievements;

  factory CreateCheckinResult.fromJson(Map<String, dynamic> j) {
    final delta = (j['points_delta'] as num?)?.toInt();
    final unlocked = (j['unlocked_achievements'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(UnlockedAchievement.fromJson)
        .toList(growable: false);
    return CreateCheckinResult(pointsDelta: delta, unlockedAchievements: unlocked);
  }
}
