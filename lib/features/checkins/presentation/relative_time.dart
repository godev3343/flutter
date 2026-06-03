// lib/features/checkins/presentation/relative_time.dart
//
// Относительное время на русском — аналог date-fns formatDistanceToNow(ru)
// с addSuffix ("назад"). Используется в карточке чек-ина.
String relativeTimeRu(String iso) {
  final dt = DateTime.tryParse(iso)?.toLocal();
  if (dt == null) return '';
  final diff = DateTime.now().difference(dt);
  final s = diff.inSeconds;

  if (s < 45) return 'меньше минуты назад';
  if (s < 90) return 'минуту назад';

  final minutes = diff.inMinutes;
  if (minutes < 45) return '${_plural(minutes, 'минуту', 'минуты', 'минут')} назад';
  if (minutes < 90) return 'час назад';

  final hours = diff.inHours;
  if (hours < 24) return '${_plural(hours, 'час', 'часа', 'часов')} назад';
  if (hours < 42) return 'день назад';

  final days = diff.inDays;
  if (days < 30) return '${_plural(days, 'день', 'дня', 'дней')} назад';

  final months = (days / 30).floor();
  if (months < 12) return '${_plural(months, 'месяц', 'месяца', 'месяцев')} назад';

  final years = (days / 365).floor();
  return '${_plural(years, 'год', 'года', 'лет')} назад';
}

/// Русское склонение числительных: 1 минута, 2 минуты, 5 минут.
String _plural(int n, String one, String few, String many) {
  final mod10 = n % 10;
  final mod100 = n % 100;
  String word;
  if (mod10 == 1 && mod100 != 11) {
    word = one;
  } else if (mod10 >= 2 && mod10 <= 4 && (mod100 < 10 || mod100 >= 20)) {
    word = few;
  } else {
    word = many;
  }
  return '$n $word';
}
