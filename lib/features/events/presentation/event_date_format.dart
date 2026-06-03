// lib/features/events/presentation/event_date_format.dart
//
// Форматирование дат афиши на русском — аналог date-fns format(ru).
// В проекте нет intl, форматируем вручную по строкам формата из веба:
//   карточка: "d MMM · HH:mm"        → "5 июн · 19:30"
//   деталь:   "EEE, d MMM · HH:mm"   → "чт, 5 июн · 19:30"
//   конец:    "HH:mm"                → "22:00"
// date-fns локаль ru использует сокращённые месяцы в род. падеже и
// сокращённые дни недели в нижнем регистре.

// Сокращённые месяцы (date-fns ru MMM): род. падеж, нижний регистр.
const _monthsShort = <String>[
  'янв', 'фев', 'мар', 'апр', 'мая', 'июн',
  'июл', 'авг', 'сен', 'окт', 'ноя', 'дек',
];

// Сокращённые дни недели (date-fns ru EEE): нижний регистр.
// DateTime.weekday: пн=1..вс=7.
const _weekdaysShort = <String>[
  'пн', 'вт', 'ср', 'чт', 'пт', 'сб', 'вс',
];

String _hhmm(DateTime d) {
  final h = d.hour.toString().padLeft(2, '0');
  final m = d.minute.toString().padLeft(2, '0');
  return '$h:$m';
}

/// "d MMM · HH:mm" — для карточки события.
String formatEventCardDate(String iso) {
  final d = DateTime.tryParse(iso)?.toLocal();
  if (d == null) return '';
  return '${d.day} ${_monthsShort[d.month - 1]} · ${_hhmm(d)}';
}

/// "EEE, d MMM · HH:mm" — для шапки детали.
String formatEventDetailDate(String iso) {
  final d = DateTime.tryParse(iso)?.toLocal();
  if (d == null) return '';
  return '${_weekdaysShort[d.weekday - 1]}, ${d.day} ${_monthsShort[d.month - 1]} · ${_hhmm(d)}';
}

/// "HH:mm" — для конца события.
String formatEventTime(String iso) {
  final d = DateTime.tryParse(iso)?.toLocal();
  if (d == null) return '';
  return _hhmm(d);
}
