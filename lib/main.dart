// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:toastification/toastification.dart';

import 'core/config/app_config.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Карта MapLibre на Android обязана рендериться через Hybrid Composition (TLHC).
  // Дефолт плагина — Virtual-Display (AndroidView), который под Impeller
  // (рендерер Flutter по умолчанию) даёт пустой серый PlatformView — отсюда
  // «карты нет совсем». Флаг переключает на texture-режим, и подложка появляется.
  MapLibreMap.useHybridComposition = true;
  await _maybeInitPosthog();
  runApp(const ProviderScope(child: GoApp()));
}

/// PostHog включаем только если в env задан ключ (иначе no-op).
Future<void> _maybeInitPosthog() async {
  if (!AppConfig.hasPosthog) return;
  try {
    final config = PostHogConfig(AppConfig.posthogKey)
      ..host = AppConfig.posthogHost
      ..captureApplicationLifecycleEvents = true;
    await Posthog().setup(config);
  } catch (_) {
    // аналитика не должна ронять запуск
  }
}

class GoApp extends ConsumerWidget {
  const GoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    return ToastificationWrapper(
      child: MaterialApp.router(
        title: 'Go',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.dark,
        routerConfig: router,
      ),
    );
  }
}
