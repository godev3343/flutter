// lib/features/map/presentation/vibe_marker_icon.dart
//
// Рендерит heat-blob (свечение vibe.glow + цветная точка vibe.color с белым
// бордером) в PNG-байты — для регистрации как icon-image в maplibre_gl
// (addImage → addSymbol). Геометрия повторяет ../frontend place-marker.tsx
// в пропорциях бокса 48: точка = 30/48 диаметра, бордер 2/48, свечение на бокс.
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Размер картинки в пикселях (с запасом под retina; масштаб задаём iconSize).
const double kBlobImageSize = 120;

Future<Uint8List> buildVibeBlobPng(Vibe vibe) async {
  const s = kBlobImageSize;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  const center = Offset(s / 2, s / 2);

  // Свечение: радиальный градиент vibe.glow → прозрачный (как radial-gradient в вебе).
  final glowPaint = Paint()
    ..shader = ui.Gradient.radial(
      center,
      s / 2,
      [vibe.glow, vibe.glow.withAlpha(0)],
      [0.0, 0.55],
    );
  canvas.drawCircle(center, s / 2, glowPaint);

  // Точка: заливка vibe.color + белый бордер.
  const dotRadius = (30.0 / 48.0) * (s / 2);
  const borderW = (2.0 / 48.0) * s;
  canvas.drawCircle(center, dotRadius, Paint()..color = vibe.color);
  canvas.drawCircle(
    center,
    dotRadius - borderW / 2,
    Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderW,
  );

  final picture = recorder.endRecording();
  final image = await picture.toImage(s.toInt(), s.toInt());
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  picture.dispose();
  image.dispose();
  return byteData!.buffer.asUint8List();
}
