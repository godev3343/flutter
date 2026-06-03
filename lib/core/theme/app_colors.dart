// lib/core/theme/app_colors.dart
//
// Дизайн-токены проекта. Источник истины — ../frontend/src/app/globals.css
// (блок `.dark`) и ../frontend/src/features/map/lib/vibe-colors.ts.
// Значения OKLCH сконвертированы в sRGB точно скриптом tool/oklch_to_hex.dart.
// ЦВЕТА В ВИДЖЕТАХ БЕРЁМ ТОЛЬКО ОТСЮДА — хардкод Color(0x..) запрещён.
import 'package:flutter/widgets.dart';

// Vibe переехал в core/model/vibe.dart (чтобы data-слой не импортировал theme).
// Ре-экспорт сохраняет обратную совместимость для presentation, импортирующего
// этот файл ради цветов и Vibe одновременно.
export '../model/vibe.dart';

abstract final class AppColors {
  // Фоны — три уровня вложенности: bg < surface < surface-hi
  static const Color background = Color(0xFF0B0D13); // tokens.bg
  static const Color surface = Color(0xFF1D1F26); // карточки
  static const Color surfaceHi = Color(0xFF2B2E36); // активные табы, кнопки в карточках
  static const Color popover = Color(0xFF16181F); // bg2 — чуть выше bg

  // Текст — три уровня контраста
  static const Color foreground = Color(0xFFF4F5F9);
  static const Color textDim = Color(0xFFA1A4AC); // описания, метаданные
  static const Color textMute = Color(0xFF666970); // caption, mono-лейблы

  // Primary = electric lime (CTA)
  static const Color primary = Color(0xFFB0EE65);
  static const Color primaryForeground = Color(0xFF0C1503); // тёмно-зелёный текст на лайме

  static const Color destructive = Color(0xFFF4514F);

  // Статусы геймификации (globals.css --color-status-*).
  static const Color statusExplorer = Color(0xFF1AD1D1); // cyan, hue=195
  static const Color statusInsider = Color(0xFFFFA86D); // amber-gold, hue=50

  // rose-500 — заливка сердечка лайкнутого чек-ина (Tailwind fill-rose-500).
  static const Color rose = Color(0xFFF43F5E);

  // Звезда рейтинга — Tailwind yellow-400 (fill/text-yellow-400 в отзывах).
  static const Color ratingStar = Color(0xFFFACC15);

  // Бордеры/инпуты — полупрозрачные
  static const Color border = Color(0x7345474E); // oklch(0.4 0.012 270 / .45)
  // Заливка инпута/OTP-слота: web `bg-input/30` → цвет border @ ~13.5% (0.45×0.30).
  static const Color inputTranslucent = Color(0x2245474E);

  // Glass / тени
  static const Color glassBg = Color(0xC70F1117); // oklch(0.18 0.012 270 / .78)
  static const Color shadowFloat = Color(0x66000000); // 0 0 0 / .4

  // Алиасы (как в globals.css)
  static const Color secondary = surfaceHi;
  static const Color secondaryForeground = foreground;
  static const Color muted = surface;
  static const Color mutedForeground = textDim;
  static const Color accent = primary;
  static const Color accentForeground = primaryForeground;
  static const Color card = surface;
  static const Color cardForeground = foreground;
  static const Color ring = primary;
}
