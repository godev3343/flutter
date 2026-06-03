// lib/features/friends/lib/vibe_match.dart
//
// Порт ../frontend/src/features/friends/lib/vibe-match.ts.
// Процент совпадения вайбов двух юзеров (Jaccard-индекс) + текстовая фраза.
import '../../../core/theme/app_colors.dart';

/// Процент совпадения вайбов двух юзеров — Jaccard-индекс:
/// |пересечение| / |объединение| * 100. Симметричен (одно и то же число
/// с обеих сторон), 100% при идентичных наборах, 0% при отсутствии общих.
///
/// null — если у любого из двоих нет вайбов: считать «совпадение» не из чего,
/// и UI покажет прочерк вместо вводящих в заблуждение 0%.
int? vibeMatchPercent(List<Vibe> a, List<Vibe> b) {
  if (a.isEmpty || b.isEmpty) return null;

  final setB = b.toSet();
  final intersection = a.where(setB.contains).length;
  final union = <Vibe>{...a, ...b}.length;

  return (intersection / union * 100).round();
}

/// Фраза совпадения вайбов (порт matchPhrase из page.tsx).
String matchPhrase(int value) {
  if (value >= 67) return 'На одной волне';
  if (value >= 34) return 'Есть общие вайбы';
  return 'Разные волны';
}
