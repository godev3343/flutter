// lib/features/chat/presentation/chat_time.dart
//
// Форматирование времени для чатов (русская локаль, без внешних пакетов):
//   chatClock      — «14:05» для таймстемпа под пузырём;
//   chatListStamp  — «14:05» сегодня, «Вчера», «Пн», «12.06» для списка чатов.
String chatClock(DateTime dt) {
  final t = dt.toLocal();
  return '${_two(t.hour)}:${_two(t.minute)}';
}

String chatListStamp(DateTime dt) {
  final t = dt.toLocal();
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final that = DateTime(t.year, t.month, t.day);
  final days = today.difference(that).inDays;

  if (days == 0) return chatClock(t);
  if (days == 1) return 'Вчера';
  if (days < 7) return _weekday(t.weekday);
  return '${_two(t.day)}.${_two(t.month)}';
}

String _two(int n) => n.toString().padLeft(2, '0');

String _weekday(int weekday) => switch (weekday) {
      DateTime.monday => 'Пн',
      DateTime.tuesday => 'Вт',
      DateTime.wednesday => 'Ср',
      DateTime.thursday => 'Чт',
      DateTime.friday => 'Пт',
      DateTime.saturday => 'Сб',
      _ => 'Вс',
    };
