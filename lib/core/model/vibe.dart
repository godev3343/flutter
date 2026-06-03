// lib/core/model/vibe.dart
//
// Доменный enum вайбов. Живёт в core/model (а не в theme), чтобы data-слой
// (модели/репозитории) не зависел от темы. Источник значений/цветов —
// ../frontend/src/features/map/lib/vibe-colors.ts.
import 'package:flutter/widgets.dart';

/// Вайбы — источник ../frontend/src/features/map/lib/vibe-colors.ts.
/// [color] — основной цвет, [glow] — он же с alpha 0.45 (для свечений/теней),
/// [label] — русский лейбл (как в оригинале).
enum Vibe {
  calm(Color(0xFF6EC3EB), Color(0x736EC3EB), 'Спокойно'),
  active(Color(0xFFFF7957), Color(0x73FF7957), 'Движ'),
  productive(Color(0xFFAAB1F7), Color(0x73AAB1F7), 'Продуктивно'),
  romantic(Color(0xFFFF8FB4), Color(0x73FF8FB4), 'Романтично'),
  musical(Color(0xFFE98DFE), Color(0x73E98DFE), 'Музыка'),
  gaming(Color(0xFFDDC52B), Color(0x73DDC52B), 'Игры'),
  networking(Color(0xFF70DDB1), Color(0x7370DDB1), 'Нетворкинг');

  const Vibe(this.color, this.glow, this.label);

  final Color color;
  final Color glow;
  final String label;
}
