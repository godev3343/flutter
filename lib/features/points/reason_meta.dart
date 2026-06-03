// lib/features/points/reason_meta.dart
//
// Порт ../frontend/src/features/points/lib/reason-meta.ts.
// Маппинг reason → UI-метаданные (label + lucide-иконка). Неизвестные reason'ы
// (бэк добавил новый, фронт не обновили) деградируют до humanize()-метки с
// иконкой circleHelp — без падения парсинга.
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ReasonMeta {
  const ReasonMeta({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

/// Известные reason'ы (синхронизированы с apps/gamification POINTS_BY_REASON).
const Map<String, ReasonMeta> _reasonMeta = {
  'checkin': ReasonMeta(label: 'Чек-ин', icon: LucideIcons.mapPin),
  'first_checkin': ReasonMeta(
    label: 'Первый чек-ин в этом месте',
    icon: LucideIcons.star,
  ),
  'friend_added': ReasonMeta(label: 'Новый друг', icon: LucideIcons.userPlus),
  'review_posted': ReasonMeta(
    label: 'Опубликован отзыв',
    icon: LucideIcons.messageSquare,
  ),
};

/// Метаданные для строки истории поинтов. Неизвестный reason → fallback
/// humanize() + circleHelp (в dev — debugPrint о рассинхроне).
ReasonMeta getReasonMeta(String reason) {
  final meta = _reasonMeta[reason];
  if (meta != null) return meta;

  if (kDebugMode) {
    debugPrint(
      '[points] Unknown reason "$reason" — add it to _reasonMeta in reason_meta.dart',
    );
  }

  return ReasonMeta(label: _humanize(reason), icon: LucideIcons.circleHelp);
}

/// snake_case → «Capitalized Words» (англ., без перевода).
/// "place_visited" → "Place Visited".
String _humanize(String reason) {
  return reason
      .split('_')
      .where((w) => w.isNotEmpty)
      .map((w) => w[0].toUpperCase() + w.substring(1))
      .join(' ');
}
