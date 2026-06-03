// lib/spikes/maplibre_spike_screen.dart
//
// Спайк карты на maplibre_gl (нативный MapLibre GL через PlatformView).
// Тёмная подложка из того же MapLibre-стиля (AppConfig.mapStyleUrl, как в
// ../frontend). Маркеры — addSymbol с PNG-иконками heat-blob (по одной на вайб),
// tap масштабирует символ (scale on active).
import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../core/config/app_config.dart';
import '../core/theme/app_colors.dart';
import 'spike_places.dart';
import 'vibe_blob_image.dart';

// PNG отрисован в 120px; iconSize подбираем так, чтобы точка была ~как в
// flutter_map (≈48dp). Активный — крупнее (scale on active).
const double _inactiveIconSize = 0.85;
const double _activeIconSize = 1.05;

class MaplibreSpikeScreen extends StatefulWidget {
  const MaplibreSpikeScreen({super.key});

  @override
  State<MaplibreSpikeScreen> createState() => _MaplibreSpikeScreenState();
}

class _MaplibreSpikeScreenState extends State<MaplibreSpikeScreen> {
  MapLibreMapController? _controller;
  Symbol? _active;

  void _onMapCreated(MapLibreMapController controller) {
    _controller = controller;
    controller.onSymbolTapped.add(_onSymbolTapped);
  }

  Future<void> _onStyleLoaded() async {
    final c = _controller;
    if (c == null) return;

    // Регистрируем по одной icon-image на каждый вайб.
    for (final vibe in Vibe.values) {
      final bytes = await buildVibeBlobPng(vibe);
      await c.addImage('blob_${vibe.name}', bytes);
    }

    // Чтобы все 30 маркеров были видны и не схлопывались коллизиями.
    await c.setSymbolIconAllowOverlap(true);

    await c.addSymbols([
      for (final place in spikePlaces)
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
    return Scaffold(
      backgroundColor: AppColors.background,
      body: MapLibreMap(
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
