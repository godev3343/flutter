// lib/features/map/presentation/map_screen.dart
//
// Главный экран — карта Астаны (maplibre_gl, нативный MapLibre GL).
// Тёмная подложка из MapLibre-стиля (AppConfig.mapStyleUrl, как в ../frontend).
// Маркеры мест — addSymbol с PNG-иконками heat-blob (по одной на вайб),
// tap масштабирует символ (scale on active). Рендерится full-bleed внутри
// AppShell — плавающий glass-pill таб-бар лежит поверх карты.
import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../../../core/config/app_config.dart';
import '../../../core/theme/app_colors.dart';
import '../data/sample_places.dart';
import 'vibe_marker_icon.dart';

// PNG отрисован в 120px; iconSize держит точку ≈48dp. Активный — крупнее.
const double _inactiveIconSize = 0.85;
const double _activeIconSize = 1.05;

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  MapLibreMapController? _controller;
  Symbol? _active;

  void _onMapCreated(MapLibreMapController controller) {
    _controller = controller;
    controller.onSymbolTapped.add(_onSymbolTapped);
  }

  Future<void> _onStyleLoaded() async {
    final c = _controller;
    if (c == null) return;

    // По одной icon-image на каждый вайб.
    for (final vibe in Vibe.values) {
      final bytes = await buildVibeBlobPng(vibe);
      await c.addImage('blob_${vibe.name}', bytes);
    }

    // Чтобы все маркеры были видны и не схлопывались коллизиями.
    await c.setSymbolIconAllowOverlap(true);

    await c.addSymbols([
      for (final place in samplePlaces)
        SymbolOptions(
          geometry: LatLng(place.lat, place.lng),
          iconImage: 'blob_${place.vibe.name}',
          iconSize: _inactiveIconSize,
          iconAnchor: 'center',
        ),
    ]);
  }

  Future<void> _onSymbolTapped(Symbol symbol) async {
    final c = _controller;
    if (c == null) return;

    final wasActive = _active?.id == symbol.id;
    if (_active != null && !wasActive) {
      await c.updateSymbol(
          _active!, const SymbolOptions(iconSize: _inactiveIconSize));
    }
    await c.updateSymbol(
      symbol,
      SymbolOptions(iconSize: wasActive ? _inactiveIconSize : _activeIconSize),
    );
    _active = wasActive ? null : symbol;
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: MapLibreMap(
        styleString: AppConfig.mapStyleUrl,
        initialCameraPosition: const CameraPosition(
          target: LatLng(astanaLat, astanaLng),
          zoom: 13,
        ),
        onMapCreated: _onMapCreated,
        onStyleLoadedCallback: _onStyleLoaded,
        myLocationEnabled: false,
        compassEnabled: false,
      ),
    );
  }
}
