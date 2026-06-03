// lib/core/config/app_config.dart
//
// Конфиг из --dart-define-from-file=env/dev.json. Секреты НЕ хардкодим.
// Запуск: flutter run --dart-define-from-file=env/dev.json
abstract final class AppConfig {
  static const String apiUrl = String.fromEnvironment('API_URL');

  static const String mapStyleUrl = String.fromEnvironment('MAP_STYLE_URL');

  static const String googleClientId =
      String.fromEnvironment('GOOGLE_CLIENT_ID');

  static const String r2PublicHost = String.fromEnvironment('R2_PUBLIC_HOST');

  static const String posthogKey = String.fromEnvironment('POSTHOG_KEY');

  static const String posthogHost = String.fromEnvironment(
    'POSTHOG_HOST',
    defaultValue: 'https://eu.i.posthog.com',
  );

  static bool get hasPosthog => posthogKey.isNotEmpty;
}
