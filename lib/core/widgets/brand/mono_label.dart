// lib/core/widgets/brand/mono_label.dart
//
// Порт web-утилиты `.text-mono-label` (globals.css):
//   font-family: Geist Mono · text-transform: uppercase · letter-spacing: .08em.
// В CSS размер/цвет НЕ заданы — наследуются от контекста. Здесь параметризованы:
//   [fontSize] по умолчанию 16 (базовый), [color] по умолчанию foreground
//   (как наследование цвета текста в `.dark`). Иконка слева — size-3.5 (14).
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';

/// TextStyle для mono-метки: Geist Mono, letter-spacing .08em от размера.
/// UPPERCASE применяет вызывающий (через [Text] с `.toUpperCase()` или [MonoLabel]).
TextStyle monoLabelStyle({
  double fontSize = 16,
  Color? color,
  FontWeight? fontWeight,
}) {
  return TextStyle(
    fontFamily: AppTheme.monoFontFamily,
    fontSize: fontSize,
    fontWeight: fontWeight,
    letterSpacing: fontSize * 0.08, // .08em
    color: color,
  );
}

/// Готовая mono-метка: UPPERCASE-текст + опциональная иконка слева.
class MonoLabel extends StatelessWidget {
  const MonoLabel(
    this.text, {
    super.key,
    this.fontSize = 16,
    this.color = AppColors.foreground,
    this.fontWeight,
    this.icon,
    this.iconColor,
  });

  final String text;
  final double fontSize;
  final Color color;
  final FontWeight? fontWeight;
  final IconData? icon;

  /// Цвет иконки (в web иногда отличается от текста, напр. иконка primary +
  /// текст foreground). По умолчанию = [color].
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text.toUpperCase(),
      style: monoLabelStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
      ),
    );
    if (icon == null) return label;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: iconColor ?? color), // size-3.5
        const SizedBox(width: 6), // gap-1.5
        Flexible(child: label),
      ],
    );
  }
}
