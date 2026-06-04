// lib/features/map/presentation/vibe_marker_icon.dart
//
// Рендерит маркер места в PNG-байты для maplibre_gl (addImage → addSymbol).
// Порт ../frontend/src/features/map/components/place-marker.tsx:
//   мягкое vibe-свечение позади → круглый пин (заливка vibe.color, белый бордер,
//   тень) → по центру иконка КАТЕГОРИИ (кофе/вино/штанга...), тёмная.
// Вайб задаёт ЦВЕТ пина, категория — ИКОНКУ внутри (разные оси, как в вебе).
// Рисуем в 2× (бокс 96px) для чёткости; на карте symbol iconSize ужимает до ~48dp.
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';

/// Размер бокса в пикселях (2× от 48dp-пина). iconSize символа = 0.5 → ~48dp.
const double kMarkerImageSize = 96;

/// icon-image для маркера события (один на всех).
const String kEventImageKey = 'event_marker';

/// Тёмный контур иконки на светлом vibe-фоне (web oklch(0.20 0.02 270)).
const Color _iconColor = Color(0xFF23252B);

/// Иконка категории места по slug (порт category-icons.ts).
/// Неизвестный/null → mapPin (нейтральный фолбэк).
IconData categoryIcon(String? slug) {
  switch (slug) {
    case 'cafe':
    case 'coffee':
      return LucideIcons.coffee;
    case 'restaurant':
      return LucideIcons.utensils;
    case 'bar':
      return LucideIcons.wine;
    case 'club':
      return LucideIcons.music;
    case 'coworking':
      return LucideIcons.briefcase;
    case 'park':
      return LucideIcons.trees;
    case 'museum':
      return LucideIcons.landmark;
    case 'shopping':
      return LucideIcons.shoppingBag;
    case 'gym':
      return LucideIcons.dumbbell;
    case 'gaming':
      return LucideIcons.gamepad2;
    default:
      return LucideIcons.mapPin;
  }
}

/// Ключ icon-image для пары (вайб, категория) — кэшируем по нему в map_screen.
String markerImageKey(Vibe vibe, String? category) =>
    'marker_${vibe.name}_${category ?? '_'}';

Future<Uint8List> buildPlaceMarkerPng(Vibe vibe, IconData icon) async {
  const s = kMarkerImageSize;
  const center = Offset(s / 2, s / 2);
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);

  // 1) Свечение: радиальный градиент vibe.color → прозрачный (web radial-gradient
  //    circle, opacity ~0.4, transparent на 55% радиуса).
  final glowPaint = Paint()
    ..shader = ui.Gradient.radial(
      center,
      s / 2,
      [vibe.color.withValues(alpha: 0.40), vibe.color.withValues(alpha: 0)],
      const [0.0, 0.55],
    );
  canvas.drawCircle(center, s / 2, glowPaint);

  // 2) Пин: радиус 30 (web 30px-диаметр × 2 / 2), тень, белый бордер 4, vibe.color.
  const pinR = 30.0;
  canvas.drawCircle(
    center.translate(0, 1.5),
    pinR,
    Paint()
      ..color = const Color(0x73000000) // box-shadow rgba(0,0,0,.45)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
  );
  canvas.drawCircle(center, pinR, Paint()..color = const Color(0xFFFFFFFF));
  canvas.drawCircle(center, pinR - 4, Paint()..color = vibe.color);

  // 3) Иконка категории по центру (Lucide-глиф, тёмная, ~32px = web 16 × 2).
  final tp = TextPainter(textDirection: TextDirection.ltr);
  tp.text = TextSpan(
    text: String.fromCharCode(icon.codePoint),
    style: TextStyle(
      fontSize: 32,
      fontFamily: icon.fontFamily,
      package: icon.fontPackage,
      color: _iconColor,
      height: 1,
    ),
  );
  tp.layout();
  tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));

  final picture = recorder.endRecording();
  final image = await picture.toImage(s.toInt(), s.toInt());
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  picture.dispose();
  image.dispose();
  return data!.buffer.asUint8List();
}

/// Маркер события (порт event-map-marker.tsx): круг bg-primary, тёмный бордер
/// (border-background), иконка-календарь белая. 64px (2×), iconSize 0.5 → ~32dp.
Future<Uint8List> buildEventMarkerPng() async {
  const s = 64.0;
  const center = Offset(s / 2, s / 2);
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);

  canvas.drawCircle(
    center.translate(0, 1.5),
    30,
    Paint()
      ..color = const Color(0x66000000) // shadow-lg
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
  );
  canvas.drawCircle(center, 30, Paint()..color = AppColors.background);
  canvas.drawCircle(center, 27, Paint()..color = AppColors.primary);

  final tp = TextPainter(textDirection: TextDirection.ltr);
  tp.text = TextSpan(
    text: String.fromCharCode(LucideIcons.calendar.codePoint),
    style: TextStyle(
      fontSize: 30,
      fontFamily: LucideIcons.calendar.fontFamily,
      package: LucideIcons.calendar.fontPackage,
      color: const Color(0xFFFFFFFF),
      height: 1,
    ),
  );
  tp.layout();
  tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));

  final picture = recorder.endRecording();
  final image = await picture.toImage(s.toInt(), s.toInt());
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  picture.dispose();
  image.dispose();
  return data!.buffer.asUint8List();
}
