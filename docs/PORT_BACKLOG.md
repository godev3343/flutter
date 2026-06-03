# Бэклог переноса экранов (Next.js → Flutter)

Источник: `../frontend/src`. Цель: `mobile/lib`. Сверено с тем, что уже есть
в `mobile/lib/features` на 2026-06-03.

> **2026-06-04 — порт-прогон.** Актуальный статус и паспорта поверхностей —
> в `docs/PORT_SPEC.md`; остаточная мелочь — в `docs/PORT_FOLLOWUPS.md`.
> Этим прогоном закрыты: auth (register/verify/forgot/reset/onboarding),
> profile-edit, users/[id], reviews, leaderboard/achievements/points,
> partner/subscription. Итоговые счётчики в конце этого файла не пересчитаны —
> смотри PORT_SPEC.md.

Легенда статуса:
- `[x]` — портнуто (есть файл в mobile, выглядит полным).
- `[~]` — частично (экран есть, но не хватает дочерних поверхностей).
- `[ ]` — не начато.
- `SKIP` — не портируем (десктоп-навигация / dev-инструмент).

Тип:
- `route` — страница (`page.tsx`) → экран/`GoRoute` во Flutter.
- `sheet` — Sheet/Dialog/Drawer → `showModalBottomSheet` / модальный route.
- `component` — крупная поверхность внутри экрана (список/секция/overlay),
  которую нужно портировать отдельно.

---

## Каркас / навигация

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `SKIP` | — | `components/layout/sidebar.tsx` | — | Десктоп-навигация (md+). На мобиле заменяется TabBar. |
| `[x]` | component | `components/layout/bottom-nav.tsx` | `core/router` / shell с `TabBar` | 5 табов: Карта, Лента, AI(overlay), Афиша, Друзья, Профиль. Бейдж поинтов на профиле. |
| `[x]` | layout | `app/(app)/layout.tsx` (AppShell + OnboardingGate) | shell + onboarding-гард | Гард: нет сессии → login; не онбордился → onboarding. |
| `[x]` | layout | `app/(auth)/layout.tsx` | `auth/presentation/auth_scaffold.dart` | |

---

## auth

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) |
|---|---|---|---|
| `[x]` | route | `app/(auth)/login/page.tsx` | `features/auth/presentation/login_screen.dart` |
| `[x]` | route | `app/(auth)/register/page.tsx` | `features/auth/presentation/register_screen.dart` |
| `[x]` | route | `app/(auth)/forgot-password/page.tsx` | `features/auth/presentation/forgot_password_screen.dart` |
| `[x]` | route | `app/(auth)/reset-password/page.tsx` | `features/auth/presentation/reset_password_screen.dart` |
| `[x]` | route | `app/(auth)/verify-email/page.tsx` | `features/auth/presentation/verify_email_screen.dart` |
| `[x]` | route | `app/(app)/onboarding/page.tsx` | `features/auth/presentation/onboarding_screen.dart` |
| `[x]` | route | — (mobile-only) | `features/auth/presentation/splash_screen.dart` |

---

## map

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `[~]` | route | `app/(app)/page.tsx` → `map/components/city-map.tsx` | `features/map/presentation/map_screen.dart` | Карта + vibe-маркеры есть. Не хватает overlay-фильтра и place-sheet (ниже). Сейчас на sample_places. |
| `[ ]` | component | `map/components/vibe-filter-bar.tsx` | `features/map/presentation/vibe_filter_bar.dart` | Overlay-бар фильтра вайбов поверх карты; скрывается когда открыт AI-Sheet. |
| `[ ]` | sheet | `map/components/place-sheet.tsx` | `features/map/presentation/place_sheet.dart` | Bottom-sheet карточки места (тап по маркеру). Точка входа в чек-ин. |
| `[ ]` | component | `map/components/user-location-marker.tsx` | `features/map/presentation/user_location_marker.dart` | Маркер геопозиции пользователя. |

---

## feed

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) |
|---|---|---|---|
| `[x]` | route | `app/(app)/feed/page.tsx` → `checkins/components/feed-list.tsx` | `features/feed/presentation/feed_screen.dart` |

---

## checkins

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `[x]` | component | `checkins/components/my-checkins-list.tsx` | `features/checkins/presentation/my_checkins_list.dart` | Встроен в профиль. |
| `[x]` | component | `checkins/components/checkin-card.tsx` | `features/checkins/presentation/checkin_card.dart` | |
| `[ ]` | sheet | `checkins/components/checkin-dialog.tsx` | `features/checkins/presentation/checkin_sheet.dart` | Флоу чек-ина (вайб + фото + комментарий). Открывается из place-sheet. Использует `media/image-picker`. |

---

## events

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `[x]` | route | `app/(app)/events/page.tsx` | `features/events/presentation/events_screen.dart` | + `event_date_filter`. |
| `[x]` | route | `app/(app)/events/[id]/page.tsx` → `event-detail-view.tsx` | `features/events/presentation/event_detail_screen.dart` | **Динамический** `[id]`. Реализован как route, не sheet (нативный back-стек). |
| `[x]` | component | `events/components/event-card.tsx` | `features/events/presentation/widgets/event_card.dart` |
| `[x]` | component | `events/components/attendance-button.tsx` | `features/events/presentation/widgets/attendance_button.dart` |

---

## reviews (фича отсутствует в mobile)

Встроены в `event-detail-view` (страница события).

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `[x]` | component | `reviews/components/reviews-section.tsx` | `features/reviews/presentation/reviews_section.dart` | Готова; не встроена — host PlaceSheet (map) пропущен. FOLLOWUPS #43. |
| `[x]` | component | `reviews/components/review-card.tsx` | `features/reviews/presentation/widgets/review_card.dart` | |
| `[x]` | sheet | `reviews/components/review-form-dialog.tsx` | `features/reviews/presentation/widgets/review_form_sheet.dart` | Фото BLOCKED (нет media). FOLLOWUPS #42. |

---

## friends

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `[x]` | route | `app/(app)/friends/page.tsx` | `features/friends/presentation/friends_screen.dart` | Табы: Друзья / Входящие / Исходящие. |
| `[x]` | component | `friends/components/friends-list.tsx` | `features/friends/presentation/widgets/friends_list.dart` |
| `[x]` | component | `friends/components/search-users-panel.tsx` | `features/friends/presentation/widgets/search_users_panel.dart` |
| `[x]` | component | `friends/components/user-card.tsx` | `features/friends/presentation/widgets/user_card.dart` |
| `[x]` | sheet | `friends/components/friendship-button.tsx` (AlertDialog «Удалить из друзей?») | `features/friends/presentation/widgets/friendship_button.dart` | Confirm-диалог внутри кнопки. |
| `[x]` | route | `app/(app)/users/[id]/page.tsx` | `features/friends/presentation/user_profile_screen.dart` | **Динамический** `[id]`. Чужой профиль + VibeMatchRing + FriendshipButton + vibe_match + VibeBadge. |

---

## profile

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `[x]` | route | `app/(app)/profile/page.tsx` | `features/profile/presentation/profile_screen.dart` |
| `[x]` | component | `friends/components/profile-header.tsx` | `features/profile/presentation/widgets/profile_header.dart` |
| `[x]` | sheet | `friends/components/profile-edit-sheet.tsx` | `features/profile/presentation/widgets/profile_edit_sheet.dart` |
| `[x]` | route | `app/(app)/profile/subscription/page.tsx` | `features/profile/presentation/subscription_screen.dart` | Go Premium (заглушка-тарифы). |
| `[x]` | route | `app/(app)/profile/partner/page.tsx` | `features/profile/presentation/partner_screen.dart` | Go for Business / B2B (заглушка). |

---

## points (нет экрана в mobile, есть только `status_helpers`)

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) |
|---|---|---|---|
| `[x]` | route | `app/(app)/profile/points/page.tsx` | `features/points/presentation/points_history_screen.dart` |
| `[x]` | component | `points/components/points-history-list.tsx` | `features/points/presentation/widgets/points_row.dart` |

---

## achievements (фича отсутствует в mobile)

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) |
|---|---|---|---|
| `[x]` | route | `app/(app)/profile/achievements/page.tsx` | `features/achievements/presentation/achievements_screen.dart` | МОК-данные (бэка нет). |
| `[x]` | component | `achievements/components/achievements-grid.tsx` | (грид-логика в `achievements_screen.dart`) |
| `[x]` | component | `achievements/components/achievement-card.tsx` | `features/achievements/presentation/widgets/achievement_card.dart` |

---

## leaderboard (фича отсутствует в mobile)

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `[x]` | route | `app/(app)/leaderboard/page.tsx` | `features/leaderboard/presentation/leaderboard_screen.dart` | Табы Все / Друзья. |
| `[x]` | component | `leaderboard/components/leaderboard-list.tsx` | (список-логика в `leaderboard_screen.dart`) |
| `[x]` | component | `leaderboard/components/leaderboard-row.tsx` | `features/leaderboard/presentation/widgets/leaderboard_row.dart` |

---

## ai

| Статус | Тип | Источник (`../frontend`) | Цель (`mobile/lib`) | Примечание |
|---|---|---|---|---|
| `[x]` | sheet | `ai/components/ai-chat-sheet.tsx` | `features/ai/presentation/ai_sheet.dart` | AI «Куда пойти». Состояние через стор. |
| `[x]` | component | `ai/components/ai-nav-button.tsx` / `ai-fab.tsx` | (в TabBar overlay) | Центральная кнопка таб-бара — открывает AI-Sheet (без роута). |

---

## dev

| Статус | Тип | Источник (`../frontend`) | Цель | Примечание |
|---|---|---|---|---|
| `SKIP` | route | `app/dev/page.tsx` | — | Dev-галерея компонентов (в проде → 404). Не портируем. |

---

## Итог

Считаем единицы переноса: **route** + **sheet** (компоненты-поверхности — это
части соответствующих экранов, перечислены для полноты, в счётчик не входят).
`Sidebar` и `dev` — SKIP, вне счётчика.

**Routes:**

| Группа | Готово | Частично | Осталось |
|---|---|---|---|
| auth | 7 | — | — |
| map | — | 1 (`/`) | — |
| feed | 1 | — | — |
| events | 2 | — | — |
| friends | 1 | — | 1 (`/users/[id]`) |
| profile | 1 | — | 2 (subscription, partner) |
| points | — | — | 1 |
| achievements | — | — | 1 |
| leaderboard | — | — | 1 |
| **Итого routes** | **12** | **1** | **6** |

**Sheets / modals:**

| Sheet | Статус |
|---|---|
| ai-chat-sheet | `[x]` |
| profile-edit-sheet | `[x]` |
| friendship confirm (AlertDialog) | `[x]` |
| place-sheet | `[ ]` |
| checkin-dialog | `[ ]` |
| review-form-dialog | `[ ]` |
| **Итого sheets** | **3 готово / 3 осталось** |

**Всего по единицам переноса (route + sheet): 24**
- Готово (`[x]`): **15**
- Частично (`[~]`): **1** (карта — есть маркеры, нет фильтра и place-sheet)
- Осталось (`[ ]`): **9** — `/users/[id]`, subscription, partner, points,
  achievements, leaderboard (routes) + place-sheet, checkin-dialog,
  review-form-dialog (sheets).
- SKIP: **2** (Sidebar, dev).

Динамические роуты (`[id]`): `events/[id]` (готово), `users/[id]` (осталось).

Целые фичи, отсутствующие в mobile: **reviews**, **achievements**, **leaderboard**;
а также экран **points** (есть только `status_helpers`).
