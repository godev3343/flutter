// lib/features/map/presentation/map_screen.dart
//
// Главный экран — карта Астаны (maplibre_gl, нативный MapLibre GL).
// Тёмная подложка из MapLibre-стиля (AppConfig.mapStyleUrl, как в ../frontend).
// Маркеры мест грузятся с /api/places/ по видимому bbox + выбранным вайбам;
// маркеры событий — с /api/events/ при включённом тумблере «События». Маркер —
// addSymbol с PNG-иконкой (пин с иконкой категории для места, календарь для
// события). Тап по месту → карточка PlaceSheet; тап по событию → деталь события.
// Сверху плавающая лента фильтра вайбов + тумблер событий.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../../../core/config/app_config.dart';
import '../../../core/theme/app_colors.dart';
import '../../events/data/event_models.dart';
import '../application/map_places_controller.dart';
import '../application/user_location_controller.dart';
import '../data/place_models.dart';
import '../data/places_repository.dart';
import 'place_sheet.dart';
import 'vibe_marker_icon.dart';
import 'widgets/vibe_filter_bar.dart';

// PNG маркера — 96px (2×). iconSize ужимает до ≈48dp; активный чуть крупнее.
const double _inactiveIconSize = 0.5;
const double _activeIconSize = 0.62;

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  MapLibreMapController? _controller;
  bool _styleReady = false;

  /// Зарегистрированные icon-image (по ключу вайб+категория и событие) — чтобы
  /// не перерисовывать PNG каждый раз.
  final Set<String> _registeredImages = {};

  /// Кэш последних данных (могли прийти до готовности стиля/контроллера).
  List<PlaceMarker> _places = const [];
  List<EventMarker> _events = const [];

  /// symbol.id → placeId / eventId, чтобы по тапу понять что открыть.
  final Map<String, String> _symbolToPlaceId = {};
  final Map<String, String> _symbolToEventId = {};
  Symbol? _active;

  // Коалесцируем параллельные перерисовки (mapPlaces и mapEvents могут
  // обновиться в одном кадре): пока идёт redraw — помечаем «нужен ещё один».
  bool _redrawing = false;
  bool _redrawAgain = false;

  void _onMapCreated(MapLibreMapController controller) {
    _controller = controller;
    controller.onSymbolTapped.add(_onSymbolTapped);
  }

  Future<void> _onStyleLoaded() async {
    final c = _controller;
    if (c == null) return;

    await c.setSymbolIconAllowOverlap(true);
    // Иконка события (одна на всех) — регистрируем сразу.
    if (_registeredImages.add(kEventImageKey)) {
      await c.addImage(kEventImageKey, await buildEventMarkerPng());
    }
    _styleReady = true;

    await _updateBbox();
    await _redraw();
  }

  Future<void> _updateBbox() async {
    final c = _controller;
    if (c == null) return;
    final region = await c.getVisibleRegion();
    final bbox = Bbox(
      region.southwest.longitude,
      region.southwest.latitude,
      region.northeast.longitude,
      region.northeast.latitude,
    );
    ref.read(mapBboxProvider.notifier).update(bbox);
  }

  /// Перерисовать все символы (места + события) под текущие данные.
  Future<void> _redraw() async {
    if (_redrawing) {
      _redrawAgain = true;
      return;
    }
    _redrawing = true;
    do {
      _redrawAgain = false;
      await _doRedraw();
    } while (_redrawAgain);
    _redrawing = false;
  }

  Future<void> _doRedraw() async {
    final c = _controller;
    if (c == null || !_styleReady) return;

    // Лениво регистрируем icon-image под каждую встреченную пару вайб+категория.
    for (final place in _places) {
      final key = markerImageKey(place.primaryVibe, place.category);
      if (_registeredImages.add(key)) {
        await c.addImage(
          key,
          await buildPlaceMarkerPng(place.primaryVibe, categoryIcon(place.category)),
        );
      }
    }

    await c.clearSymbols();
    _symbolToPlaceId.clear();
    _symbolToEventId.clear();
    _active = null;

    if (_places.isNotEmpty) {
      final placeSymbols = await c.addSymbols([
        for (final place in _places)
          SymbolOptions(
            geometry: LatLng(place.location.lat, place.location.lng),
            iconImage: markerImageKey(place.primaryVibe, place.category),
            iconSize: _inactiveIconSize,
            iconAnchor: 'center',
          ),
      ]);
      for (var i = 0; i < placeSymbols.length && i < _places.length; i++) {
        _symbolToPlaceId[placeSymbols[i].id] = _places[i].id;
      }
    }

    final eventsWithCoords = _events.where((e) => e.hasLocation).toList();
    if (eventsWithCoords.isNotEmpty) {
      final eventSymbols = await c.addSymbols([
        for (final e in eventsWithCoords)
          SymbolOptions(
            geometry: LatLng(e.lat!, e.lng!),
            iconImage: kEventImageKey,
            iconSize: _inactiveIconSize,
            iconAnchor: 'center',
          ),
      ]);
      for (var i = 0;
          i < eventSymbols.length && i < eventsWithCoords.length;
          i++) {
        _symbolToEventId[eventSymbols[i].id] = eventsWithCoords[i].id;
      }
    }
  }

  Future<void> _onSymbolTapped(Symbol symbol) async {
    final c = _controller;
    if (c == null) return;

    // Событие — сразу переход на деталь.
    final eventId = _symbolToEventId[symbol.id];
    if (eventId != null) {
      if (mounted) context.push('/events/$eventId');
      return;
    }

    final placeId = _symbolToPlaceId[symbol.id];
    if (placeId == null) return;

    // Подсветка активного места.
    if (_active != null && _active!.id != symbol.id) {
      await c.updateSymbol(
        _active!,
        const SymbolOptions(iconSize: _inactiveIconSize),
      );
    }
    await c.updateSymbol(symbol, const SymbolOptions(iconSize: _activeIconSize));
    _active = symbol;

    if (!mounted) return;
    await showPlaceSheet(context, placeId);

    if (_active?.id == symbol.id) {
      await c.updateSymbol(
        symbol,
        const SymbolOptions(iconSize: _inactiveIconSize),
      );
      _active = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Рефетч мест/событий (смена bbox/фильтра/тумблера) → перерисовать символы.
    ref.listen(mapPlacesProvider, (_, next) {
      next.whenData((v) {
        _places = v;
        _redraw();
      });
    });
    ref.listen(mapEventsProvider, (_, next) {
      next.whenData((v) {
        _events = v;
        _redraw();
      });
    });

    final topInset = MediaQuery.of(context).padding.top;

    return ColoredBox(
      color: AppColors.background,
      child: Stack(
        children: [
          MapLibreMap(
            styleString: AppConfig.mapStyleUrl,
            initialCameraPosition: const CameraPosition(
              target: LatLng(kAstanaLat, kAstanaLng),
              zoom: 13,
            ),
            onMapCreated: _onMapCreated,
            onStyleLoadedCallback: _onStyleLoaded,
            onCameraIdle: _updateBbox,
            myLocationEnabled: false,
            compassEnabled: false,
          ),
          Positioned(
            top: topInset + 12,
            left: 12,
            right: 12,
            child: const VibeFilterBar(),
          ),
        ],
      ),
    );
  }
}
