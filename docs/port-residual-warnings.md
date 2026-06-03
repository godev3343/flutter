# Остаточные WARNING после порта экранов

Накоплено при переносе экранов profile / friends / feed / events (Next.js → Flutter).
Все CRITICAL уже исправлены в соответствующих коммитах; ниже — то, что осознанно
оставлено на потом. Каждый пункт: где, что не так, как должно быть по канону.

Канон (источник истины): `../frontend` + `../frontend/src/app/globals.css`.
Радиусы (Tailwind v4 `@theme`): lg=16, xl=24, 2xl=32, 3xl=24 (дефолт, не переопределён), full=999.

---

## Сквозные (несколько экранов)

- **Тач-таргеты < 48 dp.** Inline-кнопки и иконки сделаны под web-размеры
  (`size="sm"` h-9=36, h-7=28) ради визуала 1:1 — нарушают a11y-порог 48.
  Места: `profile_screen.dart` кнопки 40, `checkin_card.dart` лайк ~28,
  `friends_screen.dart:248` `_IconBtn` 36, `friendship_button.dart:199` sm=36,
  `event_detail_screen.dart` «← К афише».
  Решение на будущее: расширить тап-зону (≥48) без изменения визуальной высоты
  (увеличить hitTest-область / обернуть в больший GestureDetector), не трогая рендер.
- **`Image.network` вместо `cached_network_image`.** Нет дискового кэша → при
  скролле/ремаунте картинка перезагружается, мелькает fallback.
  Места: `user_avatar.dart`, `checkin_card.dart`, `event_card.dart` (cover).
  Решение: добавить `cached_network_image` в pubspec и заменить точечно.
- **vibe-цвета — sRGB-хекс, а web рендерит живой OKLCH.** На P3-дисплеях оттенок
  чуть насыщеннее в вебе. Системное ограничение (см. шапку `app_colors.dart`).
  Влияет на бейджи вайбов, точки `VibeSelector`, градиенты карточек.

## profile (commit `0bfce6c`)

- **Градиент профиля — приближение.** `profile_header.dart` использует круговой
  `RadialGradient` + `alpha`, тогда как web `getProfileGradient` — эллипс
  120%×100% из угла + `color-mix in oklab`. Визуально близко, но не 1:1.
- **Skeleton не пульсирует.** `profile_screen.dart` — статичный `Container`
  цвета `surfaceHi`. Web `<Skeleton>` имеет `animate-pulse`. Обернуть в shimmer/
  `AnimatedOpacity`.
- **Аватар-пикер заменён на URL-поле.** `profile_edit_sheet.dart` — текстовое поле
  «Аватар (ссылка)» вместо web `<ImagePicker>` (круглый превью + загрузка файла).
  Требует media-фичи (загрузка в R2). Контракт `avatar_asset_id` уже сохранён.
- **Заглушки навигации → toast «Скоро».** Ссылки История/Достижения/Рейтинг и
  кнопки Go Premium / Go for Business ведут на toast, т.к. подэкраны
  (`/profile/points`, `/achievements`, `/leaderboard`, `/profile/subscription`,
  `/profile/partner`) ещё не портированы.
- **`ai_context`-счётчик** в edit-sheet — стандартный Material `maxLength`-counter
  (справа снизу) вместо кастомного `N / 500` слева как в вебе.

## friends (commit `9d388cc`)

- **Карточки пользователей некликабельны.** Web ведёт на `/users/{id}` (чужой
  профиль). Роута чужого профиля на мобиле нет. Когда появится `/users/:id` —
  обернуть `UserCard` в навигацию (переиспользовать `profile_header.dart`).
- **`friendship_id` в выдаче поиска бэк не отдаёт** (бэк-долг). Сейчас добирается
  из списков incoming/outgoing через провайдер `friendshipIdLookup`
  (`friends_controllers.dart`). После фикса бэка — читать из ответа напрямую.

## feed (commit `c0a6d3a`)

- **Автор/место в карточке некликабельны.** Web `checkin-card.tsx` оборачивает
  имя автора (→ `/users/{id}`) и место (→ `/?placeId={id}`) в `Link`.
  `checkin_card.dart` рендерит как `Text`. Добавить навигацию, когда появятся роуты.
- **Кнопка «Повторить» при ошибке догрузки** (`feed_screen.dart`) — её нет в каноне
  (web авто-ретраит по IntersectionObserver). Осознанная мобильная адаптация против
  request-storm. Оставить как есть либо привести к web-поведению — на усмотрение.

## events (commit `e472e13`)

- **Список — 1 колонка.** Web `events-list.tsx` — `grid sm:grid-cols-2
  lg:grid-cols-3`. На телефоне совпадает (1 колонка), расходится на планшете.
  Добавить адаптивную сетку при поддержке планшетов.
- **vibe-фильтрация данных не проброшена.** `events_list_controller.dart` грузит
  без `vibes`. На экране афиши UI выбора вайбов нет (на вебе фильтр приходит из
  общего с картой `?vibes=`); общего vibe-стейта на мобиле пока нет. Появится
  общий стейт карты ↔ афиши — пробросить `vibes` в `fetchEvents` (репозиторий уже
  поддерживает параметр).
- **`error.tsx` цвет заголовка.** Web форсит `text-white`, во Flutter
  `event_detail_screen.dart` — `AppColors.foreground` (на тёмной теме почти не
  отличить).

---

## Бэклог по качеству кода (не визуал, из dart-review)

- **Дедупликация cursor-контроллеров.** `feed_controller.dart` ≈ строка-в-строку
  `my_checkins_controller.dart` (`FeedState`/`MyCheckinsState`, `fetchNext`,
  `retryNext`, `toggleLike`). Вынести generic `CursorPaginationController` /
  миксин с `PaginatedState<CheckIn>` и оптимистичным лайком.
- **`toggleLike` / RSVP откатывают без тоста.** 1:1 с react-query (молчаливый
  откат). Если нужен фидбэк — пробросить ошибку/показать SnackBar (менять сразу в
  обоих контроллерах для консистентности).
- **`event_detail_screen.dart` `_openUrl`:** при `Uri.tryParse == null` (битый URL)
  тихий `return` без тоста — добавить `showErrorToast`.

## Инфраструктурные заметки

- `CLAUDE.md` и `.claude/agents/*` ссылаются на `../web` — фактический источник
  `../frontend`. Обновить пути.
- `docs/design.md` (указан в `CLAUDE.md` как источник истины) физически
  отсутствует — либо создать, либо поправить ссылку.
- `url_launcher` добавлен в pubspec (events «Открыть на сайте») — на других машинах
  может потребоваться `flutter pub get` / нативная конфигурация для релиза.
