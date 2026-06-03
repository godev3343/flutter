// lib/core/analytics/analytics.dart
//
// Тонкая обёртка над posthog_flutter. Порт ../frontend/src/lib/analytics/index.ts.
// Решает те же задачи:
//   1. Не падать без ключа (в dev/staging ключа может не быть) — no-op.
//   2. Единый источник правды по именам событий (enum, а не строки в коде) —
//      защита от опечаток и дублей (`checkin_create` vs `checkin_created`).
// posthog инициализируется один раз в main.dart (_maybeInitPosthog).
import 'package:posthog_flutter/posthog_flutter.dart';

import '../config/app_config.dart';

/// Имена событий — единый список (синхронно с web `AnalyticsEvent`). [key] —
/// строка, которая уходит в PostHog (snake_case, как на вебе).
enum AnalyticsEvent {
  signupCompleted('signup_completed'),
  loginCompleted('login_completed'),
  checkinCreated('checkin_created'),
  friendRequestSent('friend_request_sent'),
  aiQuerySent('ai_query_sent'),
  pointsHistoryViewed('points_history_viewed'),
  placeOpened('place_opened'),
  eventOpened('event_opened'),
  eventRsvpChanged('event_rsvp_changed'),
  achievementsViewed('achievements_viewed'),
  achievementUnlocked('achievement_unlocked');

  const AnalyticsEvent(this.key);

  final String key;
}

/// Тип значений свойств события (как web AnalyticsProps).
typedef AnalyticsProps = Map<String, Object>;

/// Аналитика. Все методы — no-op без ключа (AppConfig.hasPosthog) и
/// fire-and-forget (не блокируют UI; ошибки PostHog не всплывают наружу).
abstract final class Analytics {
  /// Послать событие. Не падает без ключа.
  static void track(AnalyticsEvent event, {AnalyticsProps? props}) {
    if (!AppConfig.hasPosthog) return;
    Posthog().capture(eventName: event.key, properties: props);
  }

  /// Привязать события к user_id. Вызывать после успешного login/signup.
  static void identify(Object userId, {AnalyticsProps? traits}) {
    if (!AppConfig.hasPosthog) return;
    Posthog().identify(userId: userId.toString(), userProperties: traits);
  }

  /// Сбросить identify (на logout).
  static void reset() {
    if (!AppConfig.hasPosthog) return;
    Posthog().reset();
  }
}
