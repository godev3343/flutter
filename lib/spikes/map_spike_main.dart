// lib/spikes/map_spike_main.dart
//
// Отдельная точка входа для спайка карты — без auth/router, сразу карта.
// Запуск: flutter run -t lib/spikes/map_spike_main.dart --dart-define-from-file=env/dev.json
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'maplibre_spike_screen.dart';

void main() => runApp(const MapSpikeApp());

class MapSpikeApp extends StatelessWidget {
  const MapSpikeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const MaplibreSpikeScreen(),
    );
  }
}
