// lib/features/events/application/event_date_filter.dart
//
// Пресеты date-фильтра афиши. Порт ../frontend/src/features/events/components/
// event-date-filter.tsx (presetToRange на date-fns).
// Локальный фильтр (не в URL) — пресет дешёвый, переключение мгновенное.
import '../data/events_repository.dart';

enum DateFilterPreset {
  today('Сегодня'),
  week('Неделя'),
  month('Месяц'),
  all('Все');

  const DateFilterPreset(this.label);

  final String label;
}

/// Преобразует пресет в диапазон ISO-дат (UTC, как .toISOString() в вебе).
/// `all` → null (без фильтра). weekStartsOn: понедельник.
EventDateRange? presetToRange(DateFilterPreset preset, [DateTime? nowArg]) {
  final now = nowArg ?? DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);

  switch (preset) {
    case DateFilterPreset.today:
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
      return EventDateRange(
        from: startOfDay.toUtc().toIso8601String(),
        to: endOfDay.toUtc().toIso8601String(),
      );
    case DateFilterPreset.week:
      // endOfWeek с weekStartsOn: 1 (пн) → конец воскресенья.
      // weekday: пн=1..вс=7; до конца недели daysToSunday = 7 - weekday.
      final daysToSunday = 7 - now.weekday;
      final endOfWeek = DateTime(
        now.year,
        now.month,
        now.day + daysToSunday,
        23,
        59,
        59,
        999,
      );
      return EventDateRange(
        from: startOfDay.toUtc().toIso8601String(),
        to: endOfWeek.toUtc().toIso8601String(),
      );
    case DateFilterPreset.month:
      // endOfMonth: последний день текущего месяца, 23:59:59.999.
      final firstOfNextMonth = DateTime(now.year, now.month + 1, 1);
      final endOfMonth = firstOfNextMonth.subtract(const Duration(milliseconds: 1));
      return EventDateRange(
        from: startOfDay.toUtc().toIso8601String(),
        to: endOfMonth.toUtc().toIso8601String(),
      );
    case DateFilterPreset.all:
      return null;
  }
}
