# PORT_SPEC — паспорт переноса Go (Next.js → Flutter)

> Полный визуально-функциональный паспорт каждой поверхности веб-приложения
> `../frontend` для переноса 1:1 в `mobile/lib/features`.
> Источники истины: код `../frontend/src`, `docs/design.md`,
> токены `app/globals.css` (блок `.dark`) и `features/map/lib/vibe-colors.ts`.
> Цвета сверены с `lib/core/theme/app_colors.dart`.
>
> Сгенерировано пофично (auth, map, feed, events, friends, profile, checkins, ai,
> gamification, reviews). Где детали нет в коде — стоит `TODO:проверить`, без домыслов.

## Легенда статусов
- `[x]` — портировано (есть в `mobile/lib`, близко к 1:1)
- `[~]` — частично (есть, но с расхождениями / без части функционала)
- `[ ]` — не начато

## Карта дизайн-токенов (globals.css `.dark` → app_colors.dart)
| CSS-токен / Tailwind | OKLCH | AppColors | sRGB |
|---|---|---|---|
| `--background` / `bg-background` | 0.16 0.012 270 | `background` | #0B0D13 |
| `--surface` / `--card` / `--muted` / `bg-card` | 0.24 0.014 270 | `surface` / `card` / `muted` | #1D1F26 |
| `--surface-hi` / `--secondary` / `bg-secondary` | 0.30 0.016 270 | `surfaceHi` / `secondary` | #2B2E36 |
| `--popover` (bg2) | 0.21 0.014 270 | `popover` | #16181F |
| `--foreground` / `text-foreground` | 0.97 0.005 270 | `foreground` | #F4F5F9 |
| `--text-dim` / `--muted-foreground` | 0.72 0.012 270 | `textDim` | #A1A4AC |
| `--text-mute` | 0.52 0.012 270 | `textMute` | #666970 |
| `--primary` / `--accent` (лайм CTA) | 0.88 0.18 130 | `primary` / `accent` | #B0EE65 |
| `--primary-foreground` | 0.18 0.04 130 | `primaryForeground` | #0C1503 |
| `--destructive` | 0.66 0.20 25 | `destructive` | #F4514F |
| `--border` / `--input` | 0.40 0.012 270 / .45 | `border` | #45474E @ 45% |
| `--color-status-explorer` | 0.78 0.13 195 | `statusExplorer` | #1AD1D1 |
| `--color-status-insider` | 0.82 0.14 50 | `statusInsider` | #FFA86D |
| `fill-rose-500` (лайк) | — | `rose` | #F43F5E |
| `.glass` | 0.18 0.012 270 / .78 | `glassBg` + blur24 saturate180 | #0F1117 @ 78% |
| `.glass-overlay` | black / .4 + blur10 | — | — |
| `.shadow-float` | 0 12px 40px black/.4 | `shadowFloat` | #000 @ 40% |
| `.shadow-glow-accent` | 0 12px 30px primary/.35 | — | — |
| `.shadow-glow-accent-center` | 0 0 40px primary/.45 | — | — |
| `.shadow-glow-accent-lg` / `-xl` | 0 0 64/96px primary/.4/.35 | — | — |

**Вайбы** (`Vibe` enum в app_colors.dart, `.glow` = тот же цвет @ 45%):
`calm` #6EC3EB «Спокойно» · `active` #FF7957 «Движ» · `productive` #AAB1F7 «Продуктивно» ·
`romantic` #FF8FB4 «Романтично» · `musical` #E98DFE «Музыка» · `gaming` #DDC52B «Игры» ·
`networking` #70DDB1 «Нетворкинг».

**Радиусы:** `--radius`=16. `sm`=8 `md`=12 `lg`=16 `xl`=24 `2xl`=32 `full`=999.
Tailwind: `rounded-lg`=16, `rounded-xl`=24, `rounded-2xl`=32, `rounded-full`=999.
**Отступы:** 1 unit = 4px (`p-4`=16, `gap-2`=8, `size-12`=48, `size-24`=96, `h-11`=44, `h-16`=64).
**Типографика:** `font-sans`=Geist, `font-mono`=Geist Mono. `.text-mono-label` = Geist Mono +
UPPERCASE + letter-spacing 0.08em. `h1–h3` letter-spacing −0.02em.

---

## Таблица-индекс поверхностей

> Sidebar (десктоп md+) — **SKIP**: на мобиле его заменяет TabBar (`bottom-nav.tsx` → `app_shell.dart`).
> Тип: `route` — экран-маршрут, `sheet` — модалка/bottom-sheet, `comp`/`logic`/`data` — под-элемент (для контекста).

| # | Поверхность | Тип | Источник (../frontend/src) | Цель (lib/features) | Статус |
|---|---|---|---|---|---|
| **AUTH** | | | | | |
| 1 | Auth Layout (обёртка) | shared | app/(auth)/layout.tsx | auth/presentation/auth_scaffold.dart | [x] |
| 2 | Вход / Login | route | app/(auth)/login/page.tsx | auth/presentation/login_screen.dart | [~] |
| 3 | Регистрация / Register | route | app/(auth)/register/page.tsx | auth/presentation/register_screen.dart | [x] |
| 4 | Восстановление пароля | route | app/(auth)/forgot-password/page.tsx | auth/presentation/forgot_password_screen.dart | [x] |
| 5 | Новый пароль / Reset | route | app/(auth)/reset-password/page.tsx | auth/presentation/reset_password_screen.dart | [x] |
| 6 | Подтверждение email | route | app/(auth)/verify-email/page.tsx | auth/presentation/verify_email_screen.dart | [x] |
| 7 | Онбординг | route | app/(app)/onboarding/page.tsx | auth/presentation/onboarding_screen.dart | [x] |
| 8 | Выход / Logout | inline | features/auth/logout-button.tsx | auth/application/auth_controller.dart::logout | [x] |
| 9 | Гард сессии / онбординга | logic | features/auth/{auth-gate,onboarding-gate,hooks,store}.tsx | auth/application/auth_controller.dart | [~] |
| 10 | Логотип бренда | comp | components/brand/logo.tsx | (нет) | [ ] |
| **MAP** | | | | | |
| 11 | Карта (главная) | route | app/(app)/page.tsx, features/map/components/city-map.tsx | map/presentation/map_screen.dart | [~] |
| 12 | PlaceSheet (карточка места) | sheet | features/map/components/place-sheet.tsx | map/presentation/ (нет) | [ ] |
| 13 | VibeFilterBar | comp | features/map/components/vibe-filter-bar.tsx | map/presentation/ (нет) | [ ] |
| 14 | Маркеры места / юзера | comp | features/map/components/{place-marker,user-location-marker}.tsx | map/presentation/vibe_marker_icon.dart | [~] |
| 15 | Геоконтрол / геолокация | comp | features/map/hooks/use-user-location.ts | map/presentation/ (нет) | [ ] |
| 16 | AI-FAB + TabBar (chrome) | chrome | components/layout/{bottom-nav,app-shell}.tsx | core/widgets/app_shell.dart | [~] |
| **FEED** | | | | | |
| 17 | Лента | route | app/(app)/feed/page.tsx, features/checkins/components/feed-list.tsx | feed/presentation/feed_screen.dart | [~] |
| 18 | checkin-card | comp | features/checkins/components/checkin-card.tsx | checkins/presentation/checkin_card.dart | [~] |
| 19 | infinite-list (cursor) | mechanic | features/checkins/components/checkins-infinite-list.tsx | feed/application/feed_controller.dart | [x] |
| 20 | like (мутация) | mutation | features/checkins/hooks/use-like-checkin.ts | feed_controller.toggleLike | [~] |
| **EVENTS** | | | | | |
| 21 | Афиша | route | app/(app)/events/page.tsx | events/presentation/events_screen.dart | [x] |
| 22 | Событие (детали) | route | app/(app)/events/[id]/page.tsx | events/presentation/event_detail_screen.dart | [x] |
| 23 | event-card | comp | features/events/components/event-card.tsx | events/presentation/widgets/event_card.dart | [x] |
| 24 | event-date-filter | comp | features/events/components/event-date-filter.tsx | events/application/event_date_filter.dart | [x] |
| 25 | attendance-button | comp | features/events/components/attendance-button.tsx | events/presentation/widgets/attendance_button.dart | [x] |
| 26 | event-map-marker | comp | features/events/components/event-map-marker.tsx | (нет — фича map) | [ ] |
| **FRIENDS** | | | | | |
| 27 | Друзья | route | app/(app)/friends/page.tsx | friends/presentation/friends_screen.dart | [x] |
| 28 | Профиль пользователя | route | app/(app)/users/[id]/page.tsx | friends/presentation/user_profile_screen.dart | [x] |
| 29 | Редактирование профиля | sheet | features/friends/components/profile-edit-sheet.tsx | profile/presentation/widgets/profile_edit_sheet.dart | [x] |
| 30 | user-card | comp | features/friends/components/user-card.tsx | friends/presentation/widgets/user_card.dart | [x] |
| 31 | friendship-button | comp | features/friends/components/friendship-button.tsx | friends/presentation/widgets/friendship_button.dart | [x] |
| 32 | search-users-panel | comp | features/friends/components/search-users-panel.tsx | friends/presentation/widgets/search_users_panel.dart | [x] |
| 33 | friends-list | comp | features/friends/components/friends-list.tsx | friends/presentation/widgets/friends_list.dart | [x] |
| 34 | profile-header | comp | features/friends/components/profile-header.tsx | profile/presentation/widgets/profile_header.dart | [x] |
| 35 | user-avatar | comp | components/brand/user-avatar.tsx | core/widgets/brand/user_avatar.dart | [x] |
| 36 | vibe-match (lib) | logic | features/friends/lib/vibe-match.ts | friends/lib/vibe_match.dart | [x] |
| 37 | getProfileGradient (lib) | logic | features/map/lib/vibe-colors.ts | profile_header.dart::_gradientLayers | [x] |
| **PROFILE** | | | | | |
| 38 | Профиль (свой) | route | app/(app)/profile/page.tsx | profile/presentation/profile_screen.dart | [x] |
| 39 | Партнёрам (Go for Business) | route | app/(app)/profile/partner/page.tsx | profile/presentation/partner_screen.dart | [x] |
| 40 | Подписка (Go Premium) | route | app/(app)/profile/subscription/page.tsx | profile/presentation/subscription_screen.dart | [x] |
| 41 | points-badge | comp | components/brand/points-badge.tsx | core/widgets/brand/points_badge.dart | [x] |
| 42 | status-badge | comp | components/brand/status-badge.tsx | core/widgets/brand/status_badge.dart | [x] |
| 43 | vibe-badge | comp | components/brand/vibe-badge.tsx | friends/presentation/widgets/vibe_badge.dart | [x] |
| 44 | status-schema (пороги) | logic | features/points/status-schema.ts | features/points/status_helpers.dart | [x] |
| **CHECKINS** | | | | | |
| 45 | Чек-ин (создание) | sheet | features/checkins/components/checkin-dialog.tsx | checkins/presentation/checkin_create_sheet.dart (нет) | [ ] |
| 46 | Мои чек-ины | секция | features/checkins/components/my-checkins-list.tsx | checkins/presentation/my_checkins_list.dart | [x] |
| 47 | Image-picker | comp | features/media/image-picker.tsx | media/presentation/ (нет) | [ ] |
| 48 | Медиа-пайплайн (presign→PUT→confirm) | data | features/media/{use-image-upload,r2-upload,compress}.ts | media/ (нет) | [ ] |
| 49 | Точка входа (кнопка в place-sheet) | кнопка | features/map/components/place-sheet.tsx | map/presentation/ (нет) | [ ] |
| **AI** | | | | | |
| 50 | AI «Куда пойти?» | sheet | features/ai/components/ai-chat-sheet.tsx | ai/presentation/ai_sheet.dart | [~] |
| 51 | AI-FAB (на карте) | comp | features/ai/components/ai-fab.tsx | (нет) | [ ] |
| 52 | AI-nav-button (центр TabBar) | comp | features/ai/components/ai-nav-button.tsx | (частично в app_shell) | [~] |
| 53 | suggestion-chips | comp | features/ai/components/suggestion-chips.tsx, lib/suggestions.ts | (нет) | [ ] |
| 54 | recommendation-card | comp | features/ai/components/recommendation-card.tsx | (нет) | [ ] |
| 55 | ai-chat-input | comp | features/ai/components/ai-chat-input.tsx | (нет) | [ ] |
| 56 | AI API + use-ai-recommend + store | data | features/ai/{api,hooks,lib/ai-sheet-store}.ts | (нет) | [ ] |
| **GAMIFICATION** | | | | | |
| 57 | Лидерборд | route | app/(app)/leaderboard/page.tsx | leaderboard/presentation/leaderboard_screen.dart | [x] |
| 58 | Достижения | route | app/(app)/profile/achievements/page.tsx | achievements/presentation/achievements_screen.dart | [x]³ |
| 59 | История поинтов | route | app/(app)/profile/points/page.tsx | points/presentation/points_history_screen.dart | [x] |
| 60 | leaderboard-row | comp | features/leaderboard/components/leaderboard-row.tsx | leaderboard/presentation/widgets/leaderboard_row.dart | [x] |
| 61 | achievement-card | comp | features/achievements/components/achievement-card.tsx | achievements/presentation/widgets/achievement_card.dart | [x] |
| 62 | points-history-row | comp | features/points/components/points-history-list.tsx | points/presentation/widgets/points_row.dart | [x] |
| **REVIEWS** | | | | | |
| 63 | Отзывы места (секция в PlaceSheet) | секция | features/reviews/components/reviews-section.tsx | reviews/presentation/reviews_section.dart | [x]¹ |
| 64 | Форма отзыва (create/edit) | sheet | features/reviews/components/review-form-dialog.tsx | reviews/presentation/widgets/review_form_sheet.dart | [x]² |
| 65 | rating-input (звёзды 1–5) | comp | features/reviews/components/review-form-dialog.tsx | reviews/presentation/widgets/rating_input.dart | [x] |

¹ Виджет готов, но не встроен — его хост PlaceSheet (фича map) пропущен. См. PORT_FOLLOWUPS #43.
² Выбор фото BLOCKED (нет media-пайплайна). См. PORT_FOLLOWUPS #42.
³ Достижения на МОК-данных (бэка нет, как и в ../frontend). PORT_FOLLOWUPS — TODO(backend).

---
## Auth Layout / общая обёртка (shared)
- Источник: `app/(auth)/layout.tsx`   Цель: `lib/features/auth/presentation/auth_scaffold.dart`
- Достижимость: оборачивает все `(auth)`-роуты (login, register, forgot-password, reset-password, verify-email). На мобайле — общий `AuthScaffold`, в который оборачивается каждый экран.

### Структура (сверху вниз)
- `<main>` на весь экран: `min-h-svh`, `flex items-center justify-center`, `p-4` (16). Фон `bg-background`.
- Внутри центрированный контейнер `w-full max-w-md` (макс. ширина 448px → на мобайле просто full-width с горизонтальным паддингом 16).
- Контент не скроллится в самом layout (короткие формы). На мобайле обернуть в `SingleChildScrollView` + `SafeArea`, т.к. клавиатура поднимается. Pull-to-refresh нет.

### Компоненты
- Один слот `{children}` — конкретная форма страницы.
- `(auth)/loading.tsx` и `(auth)/error.tsx`: TODO:проверить — файлов нет в `app/(auth)/` (Glob по `app/(auth)/*` вернул только страницы; отдельных `loading.tsx`/`error.tsx` в группе auth не существует, значит Next.js использует дефолтные/родительские границы).

### Визуальные токены
- Фон: `bg-background` → `AppColors.background` (#0B0D13).
- Паддинг контейнера: `p-4` → 16 со всех сторон.
- Макс. ширина: `max-w-md` → 448px.
- Центрирование по обеим осям.

### Состояния
- Без собственных состояний — рендерит детей.

### Интеракции и анимации
- Нет.

### Данные / API
- Нет.

### Бизнес-правила и edge-cases
- Нет.

### Адаптация под мобайл
- В мобайле реализован как `AuthScaffold(title, subtitle, child, showBack?)` — добавляет заголовок/подзаголовок и опциональную кнопку назад (в вебе заголовки живут в каждой странице, см. ниже). Это допустимое отклонение, т.к. визуально верх каждого auth-экрана одинаков (центрированный h1 + подпись).
- safe-area: обязательно `SafeArea` + резина под клавиатуру (`resizeToAvoidBottomInset` + scroll).

---

## Логотип бренда (компонент)
- Источник: `components/brand/logo.tsx`   Цель: `lib/core/widgets/` (или `lib/features/auth/presentation/`) — TODO:проверить (в текущем mobile auth логотип на экранах входа не используется, AuthScaffold показывает только текстовый заголовок).
- Достижимость: переиспользуемый компонент. В auth-страницах оригинала напрямую НЕ импортируется (формы начинаются сразу с `<h1>`), но входит в общий бренд-набор; описан т.к. перечислен в задаче.

### Структура (сверху вниз)
- `relative inline-block` контейнер.
- Внутри: лаймовый квадрат (`bg-primary`) со скруглением, по центру иконка `MapPin` (lucide), `strokeWidth=2.5`, цвет `primary-foreground`.
- Опциональный бейдж (`showBadge`, по умолчанию true): абсолютно позиционированный в правом-нижнем углу (`-right-1 -bottom-1`), круглый, фон `bg-background`, кольцо `ring-2 ring-background`, внутри иконка `Zap` цвета `primary`, `strokeWidth=3`, `fill="currentColor"`.

### Компоненты
- Размеры (prop `size`, по умолчанию `lg`):
  - `sm`: box `size-12 rounded-2xl` (48px, радиус 32), icon `size-6` (24), badge `size-4` (16) с svg `size-2.5` (10), glow `shadow-glow-accent-center`.
  - `md`: box `size-16 rounded-2xl` (64px, радиус 32), icon `size-8` (32), badge `size-5` (20) svg `size-3` (12), glow `-center`.
  - `lg`: box `size-24 rounded-3xl` (96px, радиус 48 → но 2xl=32 в нашей карте; `rounded-3xl`=24*? TODO:проверить — по карте rounded-2xl=32, rounded-3xl нестандартен; брать 32 как 2xl или 48 — уточнить), icon `size-12` (48), badge `size-7` (28) svg `size-4` (16), glow `shadow-glow-accent-lg`.
  - `xl`: box `size-32 rounded-3xl` (128px), icon `size-16` (64), badge `size-9` (36) svg `size-5` (20), glow `shadow-glow-accent-xl`.

### Визуальные токены
- Квадрат: фон `bg-primary` → `AppColors.primary` (#B0EE65).
- Иконка MapPin: `text-primary-foreground` → `AppColors.primaryForeground` (#0C1503).
- Бейдж-фон: `bg-background` → `AppColors.background` (#0B0D13), кольцо `ring-background`.
- Иконка Zap: `text-primary` → `AppColors.primary`.
- Тени-глоу (по размеру): `shadow-glow-accent-center` = 0 0 40px primary/.45; `-lg` = 0 0 64px primary/.4; `-xl` = 0 0 96px primary/.35.
- Радиусы: `rounded-2xl`=32, `rounded-3xl` → TODO:проверить (нет в карте; вероятно тот же 32 или больше).

### Состояния
- Статичный, без состояний.

### Интеракции и анимации
- Нет (глоу статичный через box-shadow).

### Данные / API
- Нет.

### Бизнес-правила и edge-cases
- `aria-label="Go"`.

### Адаптация под мобайл
- Реализовать `Container` с `BoxDecoration(color: primary, borderRadius, boxShadow: [glow])`, дочерний `Icon(LucideIcons.mapPin)`. Бейдж — `Positioned` поверх `Stack` с круглым контейнером и `Icon(LucideIcons.zap, fill)`.
- В текущем mobile auth логотип НЕ выведен на экраны — это отклонение от потенциального дизайна, но в вебе auth-страницы тоже без логотипа, так что ок.

---

## Вход / Login (route)
- Источник: `app/(auth)/login/page.tsx`   Цель: `lib/features/auth/presentation/login_screen.dart` (есть)
- Достижимость: `/login`. Открывается: при `isUnauthenticated` гард `OnboardingGate` редиректит сюда; ссылка «Войти» с `/register`; после успешного reset-password (`router.replace('/login')`); после logout (`LogoutButton` → `/login`); после подтверждения email на мобайле (`context.go('/login')`). Query-параметр `?next=<path>` — куда вернуться после входа (по умолчанию `/`).

### Структура (сверху вниз)
- `div.space-y-6` (вертикальный gap 24 между блоками):
  1. Заголовок-блок `space-y-2 text-center`: `<h1>` «Вход в Go» + `<p>` подпись «Оживи свой город — войди, чтобы увидеть карту вайбов».
  2. Google-кнопка по центру (`flex justify-center`). Если идёт обмен токенов (`googleLoading`) — вместо неё текст «Подключаемся...».
  3. Разделитель «или»: `flex items-center gap-3`, два `<Separator className="flex-1">` и по центру `<span>` «или» (text-xs, muted).
  4. Форма `space-y-4`: поле Email, поле Пароль (с ссылкой «Забыли?» справа от лейбла), submit-кнопка «Войти».
  5. Низ: текст «Нет аккаунта? Зарегистрироваться» (ссылка на `/register`).
- Скролл: короткая форма; обернуть в scroll под клавиатуру. Pull-to-refresh нет.

### Компоненты
- **h1** «Вход в Go» — `text-2xl font-semibold` (24px, вес 600).
- **подпись** — `text-muted-foreground text-sm` (14px, `AppColors.textDim`).
- **Google-кнопка** — `<GoogleLogin>` от `@react-oauth/google`: `theme="filled_black"`, `shape="rectangular"`, `width="320"`, `useOneTap={false}`. Рендерится сервисом Google.
- **Separator** — горизонтальная линия (border) высотой 1px, `flex-1`.
- **Label** «Email», «Пароль» — `text-sm`.
- **Input email** — `type=email`, `autoComplete=email`, `inputMode=email`.
- **Input password** — `type=password`, `autoComplete=current-password`.
- **ссылка «Забыли?»** — `text-xs`, `text-muted-foreground hover:text-foreground`, ведёт на `/forgot-password`.
- **Button «Войти»** — `w-full`, при submit показывает «Входим...», `disabled` пока `submitting`.
- **ошибки полей** — `text-destructive text-xs` под инпутом.
- **ссылка «Зарегистрироваться»** — `text-foreground hover:underline`.

### Визуальные токены
- Заголовок h1: 24px / 600 / letter-spacing -.02em (правило h1-h3).
- Подпись/нижний текст: 14px, `text-muted-foreground` → `AppColors.textDim` (#A1A4AC).
- «или»/«Забыли?»/ошибки: 12px (text-xs).
- Ошибки: `text-destructive` → `AppColors.destructive` (#F4514F).
- Ссылки: `text-foreground` → `AppColors.foreground` (#F4F5F9).
- Кнопка primary: фон `AppColors.primary` (#B0EE65), текст `AppColors.primaryForeground` (#0C1503), `w-full`, высота кнопки (UI Button) TODO:проверить точную высоту (`components/ui/button.tsx` не читался; по карте обычно h-11=44).
- Separator: цвет `border` → `AppColors.border` (#45474E @45%).
- Вертикальные отступы: `space-y-6`=24 между блоками, `space-y-4`=16 в форме, `space-y-2`=8 внутри групп, `gap-3`=12 у разделителя.

### Состояния
- loading: `submitting` → кнопка «Входим...» + disabled; `googleLoading` → текст «Подключаемся...» вместо Google-кнопки.
- error: тост `sonner` `toast.error(e.detail)` (top-center, richColors) — детальный текст из `extractError`. Ошибки валидации полей — инлайн под инпутом.
- success: `setAccessToken(access)` + `router.replace(next)`.

### Интеракции и анимации
- submit формы → `login(values)`.
- Google `onSuccess` → если нет `resp.credential` → toast «Google не вернул токен»; иначе `loginWithGoogle(credential)`. `onError` → toast «Не удалось войти через Google».
- Хаптики нет в оригинале.

### Данные / API
- `login(input)` → `POST api/auth/login` `{email, password}` → `{access, refresh}` (`tokenPairSchema`) → `persistTokens` (`POST /api/auth/set-tokens`) → возвращает `{access}`.
- `loginWithGoogle(idToken)` → `POST api/auth/google` `{id_token}` → `{access, refresh, created}` (`googleAuthResponseSchema`) → `persistTokens`.
- Стейт: zustand `useAuthStore.setAccessToken`. На мобайле → Riverpod `AuthController.loginWithEmail` / `loginWithGoogle` (уже есть).

### Бизнес-правила и edge-cases
- `next` параметр: редирект после входа (по умолчанию `/`).
- Валидация (`loginSchema`): email обязателен + формат, password `min(1)` «Введите пароль».
- email нормализуется: `trim().toLowerCase()`.

### Адаптация под мобайл
- httpOnly-cookie refresh нет → refresh сохраняется в `flutter_secure_storage` (`TokenStorage.writeRefresh`), access → в памяти (`TokenStorage.accessToken`). См. refresh-контракт в конце.
- `next` (URL-state) → на мобайле редирект делает роутер по смене `AuthState` (нет deep-next; редирект всегда на `/`). Отклонение допустимо.
- Google official-кнопка → нативный `google_sign_in` (`GoogleSignIn.signIn()` → `idToken` → `POST /api/auth/google`). В mobile уже реализовано как `OutlinedButton.icon` «Войти через Google».
- Лейблы: в mobile заголовок «С возвращением»/«Войдите, чтобы продолжить» — РАСХОЖДЕНИЕ с оригиналом («Вход в Go» / «Оживи свой город — войди, чтобы увидеть карту вайбов»). TODO:проверить — нужно привести к оригиналу для 1:1.
- В mobile нет разделителя «или» в исходном порядке (Google под формой, а в вебе — над формой). TODO:проверить порядок (web: Google → «или» → форма; mobile: форма → «или» → Google).

---

## Регистрация / Register (route)
- Источник: `app/(auth)/register/page.tsx`   Цель: `lib/features/auth/presentation/register_screen.dart` (есть)
- Достижимость: `/register`. Со ссылки «Зарегистрироваться» на `/login` и «Создать» на мобайле. После успеха → `router.replace('/verify-email?email=<email>')`.

### Структура (сверху вниз)
- `div.space-y-6`:
  1. Заголовок `space-y-2 text-center`: h1 «Создать аккаунт» + p «Минимум формальностей».
  2. Форма `space-y-4`: поле Имя (`first_name`), поле Email, поле Пароль, кнопка «Создать аккаунт».
  3. Низ: «Уже есть аккаунт? Войти» (ссылка на `/login`).
- Без Google-кнопки и разделителя (в отличие от login).

### Компоненты
- **h1** «Создать аккаунт» — `text-2xl font-semibold`.
- **подпись** «Минимум формальностей» — `text-muted-foreground text-sm`.
- **Input Имя** — `id=first_name`, `autoComplete=given-name`.
- **Input Email** — `type=email`, `autoComplete=email`, `inputMode=email`.
- **Input Пароль** — `type=password`, `autoComplete=new-password`.
- **Button** — «Создать аккаунт» / при submit «Создаём...», `w-full`, disabled при submitting.
- **ошибки** — `text-destructive text-xs`.

### Визуальные токены
- Те же, что у login: h1 24/600, подпись 14 textDim, ошибки 12 destructive, кнопка primary w-full, gap space-y-6/4/2.

### Состояния
- loading: кнопка «Создаём...» + disabled.
- error: toast.error(detail). Валидация — инлайн.
- success: редирект на `/verify-email?email=...` (тоста об успехе нет).

### Интеракции и анимации
- submit → `register(values)` → затем best-effort `requestEmailVerification({email})` (ошибки rate-limit глотаются `.catch(()=>undefined)`) → редирект на verify-email.

### Данные / API
- `register(input)` → `POST api/auth/register` `{email, first_name, password}` → `{detail}` (`registerResponseSchema`, токенов НЕТ).
- `requestEmailVerification({email})` → `POST api/auth/email/verify/request` `{email}` (best-effort).
- Хуки: на мобайле → `AuthRepository.register` + `requestEmailVerification` (есть).

### Бизнес-правила и edge-cases
- Бэк (`RegisterView`) НЕ возвращает токены — обязательно подтверждение email перед login.
- Бэк сам шлёт код при регистрации; дублирующий `requestEmailVerification` — подстраховка, rate-limit обрабатывается тихо (не блокирует юзера, он может переотправить с verify-email).
- Валидация (`registerSchema`): email формат+нормализация; `first_name` `trim().min(1)` «Введите имя», `max(100)`; password `min(8)` «Минимум 8 символов», `max(128)`.

### Адаптация под мобайл
- email передаётся в verify-email через query → на мобайле как параметр маршрута `VerifyEmailScreen(email:)` (есть).
- `encodeURIComponent(email)` → в go_router передавать через path/extra. TODO:проверить, как именно прокидывается email в роутере mobile.
- Лейблы в mobile register_screen TODO:проверить (файл не читался целиком в этой сессии — судя по login, заголовки могут отличаться от «Создать аккаунт»/«Минимум формальностей»).

---

## Восстановление пароля / Forgot Password (route)
- Источник: `app/(auth)/forgot-password/page.tsx`   Цель: `lib/features/auth/presentation/forgot_password_screen.dart` (есть)
- Достижимость: `/forgot-password`. Со ссылки «Забыли?» на login. Redirect-цель из reset-password при пустом токене (`router.replace('/forgot-password')`).

### Структура (сверху вниз)
- Два режима в одном компоненте по флагу `sent`:
- **Режим формы** (`sent=false`), `div.space-y-6`:
  1. Заголовок `space-y-2 text-center`: h1 «Восстановление пароля» + p «Отправим ссылку на твой email».
  2. Форма `space-y-4`: поле Email + кнопка «Отправить ссылку».
  3. Низ: ссылка «← Назад ко входу» (`/login`), `text-sm`, `hover:text-foreground`.
- **Режим успеха** (`sent=true`), `div.space-y-4 text-center`:
  1. h1 «Письмо отправлено».
  2. p «Если такой email зарегистрирован — ссылка для сброса пришла в почту.»
  3. ссылка «← Назад ко входу» — `text-primary text-sm hover:underline`.

### Компоненты
- **Input Email** — `type=email`, `autoComplete=email`.
- **Button** — «Отправить ссылку» / при submit «Отправляем...», `w-full`, disabled.
- **ссылка назад** — в форме `hover:text-foreground` (muted→foreground); в success `text-primary`.

### Визуальные токены
- h1 24/600; подписи 14 textDim; ошибки 12 destructive.
- Ссылка success: `text-primary` → `AppColors.primary` (#B0EE65).
- gap: form `space-y-6/4/2`; success `space-y-4`.

### Состояния
- loading: web меняет текст кнопки на «Отправляем...». Mobile-конвенция (общая для всех auth-submit, см. login/verify): кнопка показывает `AppSpinner` без смены текста, `disabled` пока идёт запрос. SPEC-MISMATCH закрыт в пользу спиннера.
- error: toast.error(detail). Валидация email инлайн.
- success: переключение на режим `sent` (НЕ редирект) — экран «Письмо отправлено».

### Интеракции и анимации
- submit → `requestPasswordReset(values)` → `setSent(true)`.

### Данные / API
- `requestPasswordReset({email})` → `POST api/auth/password/reset/request` `{email}`.
- На мобайле → `AuthRepository.requestPasswordReset` (есть).

### Бизнес-правила и edge-cases
- Anti-enumeration: текст «Если такой email зарегистрирован...» — не раскрывает, существует ли аккаунт.
- Валидация: `passwordResetRequestSchema` = только email (формат+нормализация).

### Адаптация под мобайл
- Двухрежимность через локальный bool `sent` → в mobile через локальный `setState`/state-флаг (URL не задействован).
- Лейблы mobile forgot_password_screen TODO:проверить на 1:1 соответствие.

---

## Новый пароль / Reset Password (route)
- Источник: `app/(auth)/reset-password/page.tsx`   Цель: `lib/features/auth/presentation/reset_password_screen.dart` (есть)
- Достижимость: `/reset-password?token=<token>`. Открывается по ссылке из письма (deep link). Параметр `?token=`. Если токена нет → `useEffect` редиректит на `/forgot-password`.

### Структура (сверху вниз)
- `div.space-y-6`:
  1. Заголовок `space-y-2 text-center`: h1 «Новый пароль» (без подписи).
  2. Форма `space-y-4`: скрытый `<input hidden token>`, поле «Новый пароль», поле «Повтори пароль», кнопка «Сохранить пароль».
  3. Низ: ссылка «← Назад» (`/login`), `text-sm hover:text-foreground`.

### Компоненты
- **hidden token** — `type=hidden`, регистрируется в форме (значение из query).
- **Input Новый пароль** — `id=password`, `type=password`, `autoComplete=new-password`.
- **Input Повтори пароль** — `id=password_confirm`, `type=password`, `autoComplete=new-password`.
- **Button** — «Сохранить пароль» / при submit «Сохраняем...», `w-full`, disabled.
- **ошибки** — `text-destructive text-xs` под каждым полем.

### Визуальные токены
- h1 24/600; ошибки 12 destructive; кнопка primary w-full; gap space-y-6/4/2.

### Состояния
- loading: web меняет текст кнопки на «Сохраняем...». Mobile-конвенция: `AppSpinner` без смены текста (см. forgot-password / login). SPEC-MISMATCH закрыт в пользу спиннера.
- error: toast.error(detail). Валидация инлайн (в т.ч. «Пароли не совпадают» на `password_confirm`).
- success: `toast.success('Пароль обновлён, войди заново')` → `router.replace('/login')`.

### Интеракции и анимации
- mount: если `!token` → редирект на `/forgot-password`.
- submit → `confirmPasswordReset(values)`.

### Данные / API
- `confirmPasswordReset(input)` → выкидывает `password_confirm` (клиентская проверка) → `POST api/auth/password/reset/confirm` `{token, password}`.
- На мобайле → `AuthRepository.confirmPasswordReset` (есть, шлёт `{token, password}`).

### Бизнес-правила и edge-cases
- Пустой токен → редирект на forgot-password (защита).
- `password_confirm` НЕ отправляется на бэк — только клиентская валидация совпадения.
- Валидация (`passwordResetConfirmSchema`): token `min(1)`; password `min(8)/max(128)`; refine `password===password_confirm` иначе «Пароли не совпадают» (path: password_confirm).

### Адаптация под мобайл
- `?token=` приходит из URL → на мобайле deep link / параметр маршрута. TODO:проверить, как `reset_password_screen` получает token (path param vs extra) и обрабатывает пустой токен.

---

## Подтверждение email / Verify Email (route)
- Источник: `app/(auth)/verify-email/page.tsx`   Цель: `lib/features/auth/presentation/verify_email_screen.dart` (есть)
- Достижимость: `/verify-email?email=<email>`. С register после успеха. Параметр `?email=`. Если email пустой → редирект на `/login`.

### Структура (сверху вниз)
- `div.space-y-6`:
  1. Заголовок `space-y-2 text-center`: h1 «Подтвердите email» + p «Код отправлен на <email>» (email обёрнут в `<span class="text-foreground">`).
  2. Форма `space-y-4`:
     - блок `flex flex-col items-center gap-2`: Label «Код из письма» + OTP-инпут (6 слотов).
     - кнопка «Подтвердить».
  3. Низ по центру: link-кнопка resend с таймером.

### Компоненты
- **h1** «Подтвердите email» — 24/600.
- **подпись** — `text-muted-foreground text-sm`, email внутри `text-foreground`.
- **Label** «Код из письма».
- **OTP-инпут** — `<InputOTP maxLength={6}>` с `<InputOTPGroup>` из 6 `<InputOTPSlot index={0..5}>`. Управляется через `Controller` (react-hook-form) — `value/onChange` на поле `code`.
- **Button «Подтвердить»** — `w-full`, при submit «Проверяем...», disabled.
- **resend Button** — `variant="link"`, текст: `resendIn>0` → «Отправить снова через {N}с», иначе «Отправить код снова». `disabled` пока таймер > 0.
- **ошибки code** — `text-destructive text-xs`.

### Визуальные токены
- h1 24/600; подпись 14 textDim, email-акцент `text-foreground` (#F4F5F9).
- OTP-слоты: визуал из `components/ui/input-otp` — TODO:проверить точные размеры/радиус/бордеры слотов (файл не читался; типично квадратные ячейки с border, активная — ring primary).
- link-кнопка: цвет primary/underline (variant link) — TODO:проверить (button.tsx).
- gap: space-y-6/4, внутренний `gap-2`=8.

### Состояния
- loading: кнопка «Проверяем...».
- error: toast.error(detail). Валидация: code `regex /^\d{6}$/` «6 цифр» — инлайн.
- success confirm: `toast.success('Email подтверждён')` → `router.replace('/onboarding')`.
- success resend: `toast.success('Код отправлен ещё раз')` + сброс таймера на 60.

### Интеракции и анимации
- Таймер resend: `RESEND_TIMEOUT = 60` секунд. `useEffect` декрементирует `resendIn` каждую 1000мс через `setTimeout`, пока > 0. Кнопка resend disabled пока > 0.
- mount: если `!email` → редирект `/login`.
- submit → `confirmEmailVerification(values)`.
- resend → `requestEmailVerification({email})` → сброс таймера.

### Данные / API
- `confirmEmailVerification({email, code})` → `POST api/auth/email/verify/confirm`.
- `requestEmailVerification({email})` → `POST api/auth/email/verify/request`.
- На мобайле → `AuthRepository.confirmEmailVerification` / `requestEmailVerification` (есть).

### Бизнес-правила и edge-cases
- Пустой email → редирект на login.
- Код строго 6 цифр.
- После confirm: web → `/onboarding`, mobile → `/login` (намеренно). РЕШЕНО: confirm/register не выдают токены — юзер не залогинен; и на web (`OnboardingGate`), и на mobile (router-guard) `/onboarding` всё равно отбрасывает неавторизованного на `/login`. Mobile идёт прямо на `/login` — тот же конечный экран, на один хоп меньше. SPEC-MISMATCH зафиксирован в PORT_FOLLOWUPS #15.

### Адаптация под мобайл
- `?email=` из URL → параметр маршрута `VerifyEmailScreen(email:)` (есть).
- OTP 6-слотов → РЕАЛИЗОВАНО: 6 раздельных ячеек (`_OtpInput`: прозрачный `TextField` digitsOnly поверх 6 кастомных `_Slot`, слитная группа, скругление на краях). Ячейки 44×52 (вместо web `size-8`=32) — touch-адаптация, зафиксирована в FOLLOWUPS #12. Glow-кольцо активного слота — FOLLOWUPS #9.
- Таймер resend 60с → РЕАЛИЗОВАНО (`Timer.periodic` 1с, кнопка disabled пока `>0`, текст «Отправить снова через {N}с»).
- Лейблы → ВЫРОВНЕНЫ с web: «Подтвердите email» / «Код отправлен на <email>» (email акцентом `foreground`) / Label «Код из письма».

---

## Онбординг / Onboarding (route)
- Источник: `app/(app)/onboarding/page.tsx`   Цель: `lib/features/auth/presentation/onboarding_screen.dart` (есть)
- Достижимость: `/onboarding`. Лежит в группе `(app)`, не `(auth)`. Куда ведёт: verify-email после confirm; гард `OnboardingGate` — если залогинен, но `!is_onboarded` и путь не `/onboarding` → редирект сюда. Если уже `is_onboarded` (на step 1) → редирект на `/`.

### Структура (сверху вниз)
- Если `useMe()` `isLoading` → центрированный спиннер (`size-8`, `border-2`, `border-primary`, `border-t-transparent`, animate-spin) на `min-h-svh`.
- Иначе `<main>` `bg-background flex items-center justify-center p-4 min-h-svh` с компенсацией паддингов AppShell (`-mb-[calc(7rem+safe-area)] md:-ml-64`).
- Контейнер `w-full max-w-md space-y-6`:
  1. **Прогресс** — `flex gap-1.5`, две пилюли `h-1 flex-1 rounded-full`: активная `bg-primary`, неактивная `bg-secondary`, `transition-colors`.
  2. **Step 1** (display_name + bio + consent) ИЛИ **Step 2** (vibes + ai_context).
- **Step 1:**
  - заголовок center: h1 «Расскажи о себе» (`text-3xl font-bold leading-[1.05] md:text-4xl`) + p «Это увидят друзья и люди в твоих чек-инах».
  - форма `space-y-4`: поле «Имя в приложении» (`display_name`, placeholder «Например, Aman G.»); поле «О себе (необязательно)» (`bio`, placeholder «Кофе, лонгборд, синтвейв»); чекбокс consent с лейблом «Согласен с обработкой персональных данных и Условиями использования» (`text-muted-foreground text-xs leading-relaxed`); кнопка «Дальше» + иконка `ArrowRight size-4`.
- **Step 2:**
  - заголовок center: h1 «Что тебе по вайбу?» (`text-3xl font-bold` ...) + p «AI подберёт места и события под твой ритм. До 5 вайбов — можно поменять позже.»
  - блок `space-y-4`: `<VibeSelector value onChange max={5} size="md">`; поле ai_context — Label «Расскажи об интересах (необязательно)» + `<Textarea rows={3} maxLength={500}>` placeholder «Вегетарианец, работаю удалённо, люблю джаз и настолки» + счётчик `{len} / 500` (`text-muted-foreground text-xs`).
  - кнопки `flex gap-2`: «Назад» (`variant=outline`, иконка `ArrowLeft size-4`) + «Поехали» (`flex-1`, disabled если `vibes.length===0`).

### Компоненты
- **прогресс-пилюли** — 2× `h-1` (4px высота) `flex-1` `rounded-full`.
- **Input display_name / bio** — обычные текст-инпуты.
- **Checkbox consent** — `<Checkbox checked onCheckedChange>`; управляется через `form.watch/setValue('consent', shouldValidate)`.
- **VibeSelector** — внешний бренд-компонент (выбор вайбов, max 5, size md). TODO:проверить детали `components/brand/vibe-selector.tsx` (не в задаче).
- **Textarea ai_context** — 3 строки, maxLength 500, со счётчиком.
- **Button «Дальше»/«Поехали»/«Назад»** — primary / primary flex-1 / outline.

### Визуальные токены
- h1: `text-3xl` (30) `font-bold` (700) `leading-[1.05]`, на md `text-4xl` (36) — на мобайле берём text-3xl=30/700, letter-spacing -.02em.
- подписи: `text-sm` textDim; счётчик/чекбокс-лейбл `text-xs` textDim.
- прогресс активная: `bg-primary` (#B0EE65); неактивная: `bg-secondary` → `AppColors.surfaceHi` (#2B2E36).
- кнопка outline «Назад»: border `AppColors.border`.
- фон: `bg-background`.
- иконки ArrowRight/ArrowLeft `size-4` (16).
- gap: контейнер `space-y-6`, форма `space-y-4`, прогресс `gap-1.5` (6), кнопки `gap-2` (8).
- спиннер loading: `size-8` (32), `border-2`, primary, top-transparent.

### Состояния
- loading (useMe): центрированный спиннер.
- step 1 / step 2: переключение по локальному `step`.
- error: toast.error(detail) на обоих шагах.
- success step 1: invalidate ME → `track('signup_completed')` → `setStep(2)`.
- success step 2: `setQueryData(ME, user)` → `router.replace('/')`.

### Интеракции и анимации
- прогресс — `transition-colors`.
- step1 submit → `handleStep1` → `submitOnboarding` → invalidate me → step 2.
- step2 «Поехали» → guard `vibes.length===0` (return) → `updatePreferences` → setQueryData → `/`.
- «Назад» → `setStep(1)`.
- `useEffect`: step===1 && `me.is_onboarded` → `/`.
- Аналитика: `track('signup_completed')` после step 1.

### Данные / API
- `submitOnboarding({display_name, bio, consent})` → `POST api/users/me/onboarding` → User (минимальный сериализатор). consent ОБЯЗАТЕЛЕН.
- `updatePreferences({preferred_vibes, ai_context})` → `PUT api/users/me/preferences` → затем `fetchMe()` (полный User).
- `useMe()` → `GET api/users/me` (`enabled: Boolean(accessToken)`, staleTime 5мин, retry false).
- Хуки: `useMe`, `useQueryClient` (invalidate/setQueryData ME_QUERY_KEY=['me']). На мобайле → `AuthController` (refreshMe после онбординга).

### Бизнес-правила и edge-cases
- 2 шага: step1 (профиль+consent) обязателен; step2 (vibes) — ≥1 вайб на фронте (бэк допускает 0..5), ai_context до 500 символов опционально.
- consent — required на бэке (`onboardingSchema`: `refine(v===true)` «Нужно согласие на обработку ПДн»).
- display_name: `trim().min(2)` «Минимум 2 символа», `max(100)`. bio: `trim().max(300).default('')`.
- После step1 кеш ME инвалидируется (не setQueryData) — т.к. ответ /onboarding минимальный без points/status/vibes.
- Возврат на /onboarding вручную при is_onboarded → редирект на `/` (только на step 1).

### Адаптация под мобайл
- Двухшаговость + прогресс-бар → РЕАЛИЗОВАНО: step1 (display_name+bio+consent, «Дальше») + step2 (VibeSelector+ai_context, «Поехали») + 2 пилюли прогресса. `updatePreferences` добавлен в auth_repository (`PUT /api/users/me/preferences`, body `{preferred_vibes:[v.name], ai_context}` → fetchMe). EDGE-CASE: после step1 auth-стейт НЕ обновляется (иначе router-guard выкинул бы со step2); refreshMe только после step2.
- Лейблы → ВЫРОВНЕНЫ с web: «Расскажи о себе»/«Это увидят друзья…»/«Имя в приложении»/«Дальше», «Что тебе по вайбу?»/«Поехали»/«Назад».
- VibeSelector size="md" (web) vs sm-виджет mobile — FOLLOWUPS #22. Счётчик графемы vs code units — FOLLOWUPS #23. Analytics signup_completed — FOLLOWUPS #29.
- AppShell-компенсация (`-mb/-ml`) на мобайле не нужна — bottom-nav/sidebar контролируются роутером.
- track('signup_completed') → завести аналитику на мобайле (TODO:проверить наличие слоя analytics).
- ai_context счётчик `{len}/500` → реализовать через TextField `maxLength: 500` + builder counter.

---

## Выход / Logout (inline)
- Источник: `features/auth/logout-button.tsx`   Цель: `lib/features/auth/application/auth_controller.dart::logout` (+ кнопка в profile) (контроллер есть)
- Достижимость: инлайн-кнопка (обычно на экране профиля/настроек). Не отдельный route.

### Структура (сверху вниз)
- Один `<Button variant="outline">`: «Выйти» / при loading «Выходим...», disabled.

### Компоненты
- **Button outline** — текст «Выйти»/«Выходим...».

### Визуальные токены
- variant outline: border `AppColors.border`, текст foreground. TODO:проверить точные токены outline-кнопки (button.tsx).

### Состояния
- loading: «Выходим...» + disabled.

### Интеракции и анимации
- click → `handle()`: `logout()` (в finally всегда) → `clearAuth()` (zustand clear access) → `queryClient.clear()` (сброс всего кеша) → `resetAnalytics()` (PostHog reset) → `router.replace('/login')`.

### Данные / API
- `logout()` → `POST /api/auth/clear` (Next route, чистит httpOnly cookie). Бэк сам blacklist'ит refresh при следующем использовании.
- На мобайле → `AuthController.logout`: `_tokens.clear()` + `GoogleSignIn.signOut()` + state `AuthUnauthenticated` (есть).

### Бизнес-правила и edge-cases
- Logout best-effort: даже если запрос упал — локально всё чистится (finally).
- Бэк-логаут требует refresh в body; веб обходит через cookie-clear. На мобайле refresh лежит в secure storage — TODO:проверить, нужно ли явно дёргать `POST /api/auth/logout` с refresh в body (в текущем mobile `logout` НЕ зовёт бэк, только локально чистит + Google signOut — допустимо, бэк blacklist'нет refresh при следующем использовании).

### Адаптация под мобайл
- cookie-clear не нужен → `flutter_secure_storage` clear + обнуление access в памяти.
- `queryClient.clear()` → на мобайле инвалидация/сброс Riverpod-провайдеров серверных данных (TODO:проверить, делается ли это).
- `resetAnalytics()` → завести при наличии аналитики.

---

## Гард сессии и онбординга (логика, не surface)
- Источник: `features/auth/auth-gate.tsx`, `features/auth/onboarding-gate.tsx`, `features/auth/hooks.ts`, `features/auth/store.ts`, `app/providers.tsx`   Цель: `lib/features/auth/application/auth_controller.dart` (bootstrap + state), роутер-редиректы (есть)
- Достижимость: AuthGate оборачивает всё дерево (в `providers.tsx`: `GoogleOAuthProvider > QueryClientProvider > AuthGate > children`). OnboardingGate оборачивает `(app)`-роуты.

### Логика AuthGate
- При монтировании: `POST /api/auth/refresh` (`credentials: same-origin`). Если ok → `setAccessToken(data.access)`. Любая ошибка глотается (юзер не залогинен).
- Пока `!ready` — полноэкранный оверлей-спиннер (`fixed inset-0 z-50`, `bg-background`, спиннер `size-8 border-2 border-primary border-t-transparent animate-spin`).
- После ready: рендерит `<IdentifyOnMe>` (PostHog identify по `me.id`, `has_consent = me.is_onboarded`) + children.
- Mobile-аналог: `AuthController.build()` → `AuthLoading` + `_bootstrap()` (читает refresh из secure storage → `refresh()` → `fetchMe()` → `AuthAuthenticated`/`AuthUnauthenticated`). Splash-экран = оверлей-спиннер.

### Логика OnboardingGate
- `isUnauthenticated` → `/login`.
- `me && !me.is_onboarded && pathname !== '/onboarding'` → `/onboarding`.
- Не блокирует рендер (страницы сами рисуют skeleton).
- Mobile-аналог: редиректы в go_router `redirect` по `AuthState` + `user.isOnboarded`.

### useMe / store
- `useMe`: `useQuery(['me'], fetchMe, enabled: Boolean(accessToken), staleTime 5мин, retry false)`. `isUnauthenticated = !accessToken || query.isError`.
- store (zustand): `accessToken` ТОЛЬКО в памяти; `setAccessToken`, `clear`.
- Mobile: access в `TokenStorage.accessToken` (память), refresh в secure storage.

### Refresh-контракт (детально — для мобайла)
Веб использует Next.js route-прослойку (httpOnly cookie). На мобайле прослойки нет — ходим прямо на бэк.

1. **set-tokens** (`POST /api/auth/set-tokens`, веб-route): принимает `{access, refresh}` (оба `min(1)`), кладёт `refresh` в httpOnly cookie `refresh_token` (`maxAge = 60*60*24*30` = 30 дней, `sameSite=lax`, `secure` в prod, `path=/`), возвращает `{access}`.
   → Мобайл: `TokenStorage.writeRefresh(refresh)` (flutter_secure_storage) + `accessToken = access` (память). Реализовано в `AuthController._persist`.
2. **refresh** (`POST /api/auth/refresh`, веб-route): читает cookie `refresh_token`; если нет → 401 `{detail:'No refresh token'}`. Иначе проксирует на бэк `POST {API_URL}/api/auth/refresh` с body `{refresh}`. Если upstream недоступен → 503. Если upstream не ok → удаляет cookie, 401. Если ok → бэк отдаёт `{access, refresh?}`; при наличии нового `refresh` обновляет cookie; возвращает `{access}`.
   → Мобайл: `AuthRepository.refresh(refreshToken)` шлёт `POST {API_URL}/api/auth/refresh` `{refresh}` → `TokenPair{access, refresh}` (`tokenPairSchema`). Затем `_persist` (ротация refresh). Реализовано в `_bootstrap`.
   → ВАЖНО: бэк-эндпоинт может вернуть НОВЫЙ refresh (ротация) — mobile это учитывает (TokenPair содержит refresh, `_persist` перезаписывает secure storage). Если бэк refresh не ротирует — TODO:проверить, что `tokenPairSchema` (требует `refresh`) не упадёт (в вебе `refresh?` опционален в ответе бэка). РАСХОЖДЕНИЕ: web-схема ответа refresh — `{access, refresh?}` (refresh опционален), а mobile `tokenPairSchema`/`TokenPair.fromJson` требует refresh. TODO:проверить, всегда ли бэк отдаёт refresh на /api/auth/refresh.
3. **clear** (`POST /api/auth/clear`, веб-route): удаляет cookie `refresh_token`, `{ok:true}`.
   → Мобайл: `TokenStorage.clear()`.
4. **401-интерцептор** (`lib/api/client.ts`): на 401 (кроме самого /refresh и уже-retried) — single-flight `performRefresh()` → если успех, повторяет запрос с новым access и заголовком `x-retry:1`; если нет → `clear()`.
   → Мобайл: dio-interceptor с тем же single-flight поведением. TODO:проверить, реализован ли авто-refresh на 401 в `core/network/api_client.dart` (в auth-слое не виден).

### Формат ошибок (extractError)
- Бэк: `{detail, code, errors?}`. `errors` (ValidationError) → строится человеческое сообщение `{Label}: {msgs}` через FIELD_LABELS (email→Email, password→Пароль, first_name→Имя, code→Код, token→Ссылка, consent→Согласие, …).
- ZodError → «Не удалось разобрать ответ сервера (path)».
- TimeoutError → «Сервер не отвечает…»; AbortError → «Запрос отменён»; прочее → «Сетевая ошибка».
- → Мобайл: `core/network/api_error.dart::describeApiError` (используется в экранах). TODO:проверить, маппит ли он `errors{}` с FIELD_LABELS так же детально, как веб.

### Тосты
- `sonner` `<Toaster position="top-center" richColors>` в providers.
- → Мобайл: `core/widgets/app_toast.dart` (`showErrorToast`/`showSuccessToast`), позиция top-center. TODO:проверить позицию/стиль на 1:1.
## Карта (route)
- Источник: `frontend/src/app/(app)/page.tsx`, `frontend/src/features/map/components/city-map.tsx`, `city-map-loader.tsx`   Цель: `lib/features/map/presentation/map_screen.dart`
- Достижимость: home route `/`. Группа `(app)` обёрнута в `OnboardingGate` (layout.tsx): редирект на `/login` без сессии, на `/onboarding` если не онбордился. Параметр `?placeId=<id>` открывает PlaceSheet (single source of truth — URL). Параметр `?vibes=calm,active` — выбранные вайб-фильтры.

### Структура (сверху вниз)
- Страница `MapPage`: `h-[100dvh] w-full` минус глобальный padding AppShell (`-mb-[calc(7rem+env(safe-area-inset-bottom))]`, на desktop `md:mb-0`). Карта живёт ПОД floating-TabBar, занимает весь viewport; TabBar поверх.
- `CityMap` — корневой `div.relative.h-full.w-full`. Внутри по z-стеку:
  - `<Map>` MapLibre (full-bleed), `initialViewState` = ASTANA_CENTER zoom 13, стиль из `env.NEXT_PUBLIC_MAP_STYLE_URL`, `attributionControl={{compact:true}}`.
  - Внутри карты: `NavigationControl position="bottom-right" showCompass={false}` (zoom +/-, через CSS-override опущен в самый низ z-стека); `UserLocationMarker` (если geoStatus granted); список `PlaceMarker`; список `EventMapMarker` (если showEvents).
  - `VibeFilterBar` — `absolute inset-x-0 top-0 z-10 px-3 pt-3` (поверх карты сверху, под safe-area top).
  - Стек правого нижнего угла `absolute bottom-[13.5rem] right-3 z-20 flex flex-col items-end gap-2 pointer-events-none`: сверху `AiFab`, ниже геокнопка `Crosshair`.
  - Индикатор "Загрузка…" (isFetching) — `absolute bottom-3 left-1/2 z-10 -translate-x-1/2`, pill.
  - `PlaceSheet` (bottom sheet) — поверх всего.
- Карта не скроллится (фикс. высота); скролл только внутри PlaceSheet.

### Компоненты
- **PlaceMarker** (`place-marker.tsx`): `<Marker anchor="center">`. Кнопка-обёртка `h-12 w-12` (48). Внутри: (1) vibe-glow позади — `radial-gradient(circle, color.value 0% → transparent {active?65:55}%)`, opacity `active?0.9:0.4`, transform `scale(active?1.15:1)`, transition 200ms; (2) пин — круг `size = active?36:30` px, fill = `VIBE_COLORS[primary_vibe].value`, `border: 2px solid #ffffff`, `boxShadow: 0 1px 4px rgba(0,0,0,0.45)`, transition 200ms; внутри иконка категории (`getCategoryIcon`) size `active?18:16`, strokeWidth `active?2.25:2`, color `oklch(0.20 0.02 270)` (тёмная). z-стек Marker: `active?10:1` (place=1, event=5, active place=10, user=20).
- **UserLocationMarker** (`user-location-marker.tsx`): `<Marker anchor="center" zIndex:20>`, `div.relative.h-4.w-4` (16): пульс `animate-ping rounded-full bg-blue-500/40` + точка `rounded-full border-2 border-white bg-blue-500 shadow-lg`. Цвет blue-500 (`#3B82F6`) — TODO:проверить (не в токенах).
- **VibeFilterBar** (`vibe-filter-bar.tsx`): горизонтальная скролл-полоса чипов. Контейнер `pointer-events-none` сверху, при aiOpen → `-translate-y-2 opacity-0` (скрывается под AI). Внутренний pill: `flex gap-2 overflow-x-auto rounded-full p-1.5 shadow-lg bg-card/85 border border-border backdrop-blur-md`, скроллбар скрыт, mask-fade справа (`linear-gradient(to right, black 85%, transparent 100%)`). Чипы — `ToggleChip size="sm"`: для вайбов `activeColor=VIBE_COLORS[vibe].value` (active → фон vibe-цвет, текст `var(--background)`, border transparent); inactive → `bg-secondary/60 text-foreground border-border`. После 7 вайб-чипов — вертикальный разделитель `w-px self-stretch bg-border`, затем чип "События" (ToggleChip без activeColor → active=bg-primary).
- **ToggleChip** (`toggle-chip.tsx`): `shrink-0 rounded-full border font-medium transition-all 200ms`; size sm `px-3 py-1.5 text-xs`, md `px-4 py-1.5 text-sm`.
- **AiFab** (`ai-fab.tsx`): `h-12 w-12 rounded-full border bg-primary text-primary-foreground border-primary/40 shadow-glow-accent-center`, иконка `Sparkles size-5`. По тапу — открывает AI-sheet (zustand setOpen(true)). Сам sheet не рендерит.
- **Геокнопка** (внутри city-map.tsx): `h-12 w-12 rounded-full bg-card/90 text-foreground border border-border backdrop-blur-md hover:bg-primary/15`, иконка `Crosshair h-5 w-5`, aria "Моя локация".
- **NavigationControl** (zoom +/-): нативный MapLibre, `bottom-right`, без компаса.

### Визуальные токены
- background `#0B0D13` → AppColors.background; card/`bg-card` `#1D1F26` → surface; secondary `#2B2E36` → surfaceHi; foreground `#F4F5F9`; muted-foreground `#A1A4AC`; text-mute `#666970`; border/input `#45474E@45%`; primary/lime `#B0EE65`; primary-foreground `#0C1503`.
- VIBE (value / glow=@45% / label): calm `oklch(0.78 0.10 230)` "Спокойно"; active `oklch(0.74 0.18 35)` "Движ"; productive `oklch(0.78 0.10 280)` "Продуктивно"; romantic `oklch(0.78 0.14 360)` "Романтично"; musical `oklch(0.78 0.18 320)` "Музыка"; gaming `oklch(0.82 0.16 100)` "Игры"; networking `oklch(0.82 0.12 165)` "Нетворкинг". `VIBE_LIST` = ключи в этом порядке.
- Радиусы: чипы/кнопки/пины `rounded-full`=999; фильтр-pill `rounded-full`. Spacing: `bottom-[13.5rem]`=216px стек FAB+гео; `right-3`/`px-3`=12; `gap-2`=8; `p-1.5`=6; `bottom-3`=12.
- Маркер места: бокс 48×48; пин 30 (inactive) / 36 (active); бордер 2px white; тень `0 1px 4px rgba(0,0,0,0.45)`; иконка 16/18; glow opacity 0.4/0.9, scale 1/1.15.
- User-marker: 16×16, бордер 2px white, ping-пульс.
- Glass: card@85% + `backdrop-blur-md` (фильтр-бар, гео-кнопка card@90%, лоадер-pill card@90%). `shadow-glow-accent-center` = `0 0 40px primary/.45` (AiFab). `shadow-lg` (фильтр-бар), `shadow-float`=`0 12px 40px black/.4` (TabBar).
- Типографика: лоадер-pill `text-xs text-muted-foreground`; чипы `text-xs`; distance в PlaceSheet `.text-mono-label` (mono+UPPERCASE+ls .08em).

### Состояния
- loading (первичный chunk): `city-map-loader.tsx` показывает `<div>Карта загружается…</div>` (`bg-background text-sm text-muted-foreground`, центр). Это пока грузится JS-бандл maplibre (`ssr:false`).
- loading (данные мест): `isFetching` → pill "Загрузка…" внизу по центру. `placeholderData: keepPreviousData` — маркеры не мигают между bbox-запросами.
- empty (нет мест в bbox): просто нет маркеров, спец-UI нет.
- error: для списка мест — нет явного UI (тихо). Для route-уровня — `app/(app)/error.tsx`: карточка `bg-card border border-border rounded-3xl p-8 shadow-2xl`, h1 "Что-то пошло не так", текст + кнопка "Попробовать снова" (Button + `RefreshCw size-4`), Sentry.captureException. TODO:проверить — sonner-тостов в map-фиче нет.
- success: маркеры + опционально events.

### Интеракции и анимации
- Тап по PlaceMarker → `onClick(place.id)` → `setSelectedId` пишет `?placeId=<id>` в URL (router.replace, scroll:false) → открывается PlaceSheet. `e.stopPropagation()`.
- Active-маркер: scale glow 1.15 + opacity 0.9, пин 30→36, иконка 16→18 / strokeWidth 2→2.25, z 1→10. transition-all 200ms.
- Drag/move карты → `onMoveEnd` пересчитывает bbox из `map.getBounds()` (west/south/east/north). `onLoad` тоже ставит начальный bbox и `mapLoaded=true`.
- Фильтр-чипы: тап → `toggle(vibe)` мутирует `?vibes=` в URL. Чип "События" → локальный `showEvents` toggle.
- Геокнопка: если geoStatus≠granted или нет coords → `requestGeo()`; иначе `flyTo(userLocation, zoom 15, 600ms)`.
- Автоцентр: при `mapLoaded && geoStatus==="granted" && userLocation` один раз `flyTo(userLocation, zoom 15, 600ms)` (guard didAutoCenter). При denied/error — остаётся на ASTANA_CENTER.
- AI открыт → VibeFilterBar анимированно прячется (`-translate-y-2 opacity-0`, aria-hidden, pointer-events off).
- Хаптика: TODO:проверить (в вебе нет).

### Данные / API
- `GET /api/places/?bbox=lng_min,lat_min,lng_max,lat_max[&vibe=calm,active]` (trailing slash обязателен; vibe — единый CSV-параметр `vibe`, не `vibes`). bbox округляется до 3 знаков (`roundBbox`, под Redis-кеш бэка). Ответ — массив (без пагинации) ИЛИ `{results,next,previous}`; `placesPageSchema` нормализует оба в `{results,next,previous}`.
- `GET /api/places/:id/` → `placeDetailSchema`.
- Хуки: `usePlaces(bbox, vibes)` — bbox дебаунс 250ms (`useDebouncedValue`), `keepPreviousData`, staleTime 30s, enabled при bbox≠null. `usePlaceDetail(id)` — enabled при id≠null, staleTime 60s. queryKeys: `mapKeys.places(bbox, sortedVibes)`, `mapKeys.place(id)`.
- → Riverpod: `usePlaces`→AsyncNotifier по bbox+vibes; `usePlaceDetail`→family AsyncNotifier по id; vibe-filter→Notifier; user-location→Notifier. TODO:проверить — в `lib/features/map` пока только sample-данные, провайдеров/repository нет.

### Бизнес-правила и edge-cases
- `primary_vibe` маркера: бэк может прислать null → fallback `'calm'` (в schema).
- `primary_vibe` детали: вычисляется как vibe с максимальным `weight` среди `vibes[]`; пусто → `'calm'`.
- Цвет пина — по `primary_vibe` (одна ось — цвет); иконка — по `category` (другая ось). Неизвестная/null категория → `MapPin`.
- Координаты: бэк отдаёт плоско `lat,lng` → нормализуются в `{location:{lat,lng}}`. id: number → string.
- Дистанция (PlaceSheet): `haversineMeters(userLocation, place.location)`, R=6371000м. `CHECKIN_RADIUS_METERS=100`. Чек-ин доступен только при distance≤100м.
- bbox дебаунс 250ms — не дёргать сеть на каждый кадр.

### Адаптация под мобайл
- MapLibre web (react-map-gl) → нативный `maplibre_gl` (`MapLibreMap`, в `map_screen.dart`). Стиль из `AppConfig.mapStyleUrl`. Маркеры — `addSymbol` с PNG-иконками (`vibe_marker_icon.dart` рисует heat-blob на Canvas, по одной icon-image на вайб), `setSymbolIconAllowOverlap(true)`. Active scale: `iconSize` 0.85→1.05 (вместо 30→36 px). PNG=120px.
- Sidebar (desktop) → не портируется на мобайл; навигация только TabBar (`app_shell.dart`).
- URL `?placeId`/`?vibes` → должны стать Riverpod-состоянием (на мобайле нет URL). TODO:проверить — в текущем порту не реализовано.
- hover → pressed/active states.
- TODO:проверить — порт частичный: PlaceSheet, VibeFilterBar, UserLocationMarker, AiFab-на-карте, геокнопка, NavigationControl, индикатор загрузки, реальные данные (API) НЕ перенесены; используется `samplePlaces` (30 точек по спирали).

---

## PlaceSheet (sheet)
- Источник: `frontend/src/features/map/components/place-sheet.tsx`   Цель: lib/features/map/presentation/ (TODO:проверить — не создан)
- Достижимость: открывается из `CityMap` при `placeId !== null` (URL `?placeId=<id>`). Закрытие → `onClose` → `setSelectedId(null)` (удаляет placeId из URL).

### Структура (сверху вниз)
- shadcn `<Sheet side="bottom">`, `SheetContent`: `max-h-[85vh] gap-0 overflow-y-auto p-0`; на desktop `sm:side-right sm:max-w-md`. Скроллится по вертикали.
- Cover-фото (если `photos[0]`): `relative h-48 w-full overflow-hidden`, `<Image fill object-cover objectPosition: center 30%`, src = `photos[0].feed_url ?? photos[0].url`. Full-bleed, без padding.
- `SheetHeader` (`space-y-3 px-4 pt-4`; если place не загружен — `sr-only`):
  - Vibe-бейджи: если `vibes.length>0` — по каждому `span rounded-full px-2.5 py-0.5 text-xs font-medium text-background`, bg = `VIBE_COLORS[v.vibe].value`, `opacity: 0.4 + weight*0.6`, текст = label. Иначе один бейдж по `primary_vibe` (без opacity-модуляции).
  - `SheetTitle` (`text-2xl`) = place.name (fallback "Информация о месте").
  - `SheetDescription` (`space-y-1 text-sm text-muted-foreground`): category (`Tag` icon h-3.5), address (`MapPin`), hours (`Clock`) — каждый если есть.
- Контент (`space-y-6 px-4 pb-6 pt-4`):
  - description `text-sm leading-relaxed text-foreground/90` (если есть).
  - distance-блок (`space-y-2`): label `.text-mono-label text-muted-foreground` + `Button w-full` чек-ин.
  - `ReviewsSection` (другая фича).
- `CheckinDialog` (другая фича) — рендерится рядом, открывается из кнопки.

### Компоненты
- Vibe-бейдж (inline, см. выше) — НЕ `vibe-badge.tsx`; opacity по weight.
- Чек-ин Button: `w-full`, `disabled={!canCheckin}`, label "Чек-ин" / "Подойдите ближе для чек-ина", `title` "Подойдите ближе (≤ 100 м)".
- Skeleton-блоки и error-текст (см. Состояния).

### Визуальные токены
- Cover h-48 = 192px. SheetContent max-h 85vh, desktop max-w-md (28rem/448px). Бейджи: `px-2.5 py-0.5`=10/2, `rounded-full`, текст `text-background` (`#0B0D13`). Радиус skeleton cover `rounded-2xl`=32.
- text-background на vibe-бейдже (тёмный текст на светлом vibe). distance — mono-label. Кнопка — primary (lime) когда enabled.
- px-4=16 общий горизонтальный padding секций. gap-1.5=6 в description-строках. Иконки h-3.5=14.

### Состояния
- loading (`isLoading`): блок `space-y-4 px-4 py-4`: Skeleton cover `h-48 rounded-2xl`, `h-6 w-2/3`, `h-4 w-1/2`, `h-20 w-full`. Header — sr-only (place ещё null).
- error (`isError`): `px-4 py-8 text-center text-sm text-muted-foreground` "Не удалось загрузить место. Попробуйте ещё раз."
- success: cover (если фото) + header + контент.
- empty фото: cover-блок не рендерится.

### Интеракции и анимации
- `onOpenChange(v) => !v && onClose()` — свайп/тап вне/Esc закрывают.
- Тап "Чек-ин" (только если canCheckin) → `setCheckinOpen(true)` → CheckinDialog.
- Анимация открытия/закрытия — стандартный Radix Sheet slide снизу (mobile) / справа (desktop).

### Данные / API
- `usePlaceDetail(placeId)` → `GET /api/places/:id/`. → Riverpod family по id (TODO:проверить — не реализован).
- distance считается клиентски из `userLocation` (передаётся из CityMap, только если geoStatus granted) и `place.location`.

### Бизнес-правила и edge-cases
- distance: null → "Локация не определена"; <1000 → `${round}м`; иначе `${(d/1000).toFixed(1)} км`.
- canCheckin = distance≠null && distance≤100.
- Header всегда монтируется (Radix требует SheetTitle) — при незагруженном place он sr-only.
- hours: из `hours` или сериализованного `hours_json`.
- category может прийти строкой или объектом `{slug,name_ru}` → берётся slug.

### Адаптация под мобайл
- Radix `Sheet side="bottom"` → Flutter `showModalBottomSheet` / draggable scrollable sheet (max-h 85vh, drag-to-dismiss). На мобайле всегда снизу (desktop side-right не нужен).
- `next/image` cover → `Image.network` / cached image, fit cover, alignment ~`Alignment(0, -0.4)` (center 30%).
- URL `?placeId` → Riverpod selected-id provider.
- TODO:проверить — PlaceSheet, distance-хелпер, checkin-кнопка в мобайл-порту отсутствуют.

---

## VibeFilterBar (component)
- Источник: `frontend/src/features/map/components/vibe-filter-bar.tsx` + `use-vibe-filter.ts` + `toggle-chip.tsx`   Цель: lib/features/map/presentation/ (TODO:проверить — не создан)
- См. полный визуальный спек в разделе «Карта → Компоненты». Состояние выбранных вайбов — `useVibeFilter`: чтение из `?vibes=` (CSV, валидируется `vibeSchema.safeParse`), `toggle`/`clear` пишут URL (router.replace). На мобайле → Riverpod Notifier `List<Vibe>`. 7 вайб-чипов в порядке VIBE_LIST + разделитель + чип "События" (локальный showEvents).

---

## Маркеры (component)
- Источник: `place-marker.tsx`, `user-location-marker.tsx`, `category-icons.ts`, `vibe-colors.ts`   Цель: `lib/features/map/presentation/vibe_marker_icon.dart` (PlaceMarker частично), user-marker TODO:проверить
- Полный спек размеров/glow/цветов — в «Карта → Компоненты» и «Визуальные токены».
- category-icons: cafe/coffee→Coffee, restaurant→Utensils, bar→Wine, club→Music, coworking→Briefcase, park→Trees, museum→Landmark, shopping→ShoppingBag, gym→Dumbbell, gaming→Gamepad2; null/неизвестно→MapPin. TODO:проверить — в мобайл-порту иконка категории внутри пина НЕ рисуется (`vibe_marker_icon.dart` рисует только blob+точку+бордер, без category-иконки).
- Мобайл active-scale реализован через iconSize 0.85↔1.05 (не px-размер).

---

## Геоконтрол / геолокация (component)
- Источник: `use-user-location.ts` + геокнопка в `city-map.tsx`   Цель: TODO:проверить — не реализован (`map_screen.dart`: `myLocationEnabled:false`)
- ASTANA_CENTER = `{lat:51.169, lng:71.449}`. GEO_OPTIONS: highAccuracy, timeout 8000, maximumAge 30000. status: idle/requesting/granted/denied/error. fallback (не strict): denied/error → ASTANA_CENTER с `isReal:false`; strict → coords null (для чек-ина). `auto:true` — запрос на маунте.
- На мобайле web Geolocation API → пакет geolocation (TODO:проверить какой), permissions-flow + fallback на ASTANA_CENTER.

---

## AI-FAB / TabBar (chrome components)
- Источник AI-FAB: `ai-fab.tsx` (на карте, `bottom-[13.5rem] right-3 z-20`, над геокнопкой). Источник TabBar: `bottom-nav.tsx`, `app-shell.tsx`.   Цель: `lib/core/widgets/app_shell.dart` (TabBar — портирован), AiFab-на-карте — TODO:проверить (есть только AI в TabBar).
- TabBar (BottomNav): floating glass-pill, `fixed bottom-6 left-3 right-3 h-16 z-40 md:hidden`, `glass rounded-xl shadow-float px-1.5`. 6 ячеек `grid-cols-6`: Карта(`/`) · Лента(`/feed`) · [AI middle, overlay-кнопка] · Афиша(`/events`) · Друзья(`/friends`) · Профиль(`/profile`). Активный таб — пилюля `bg-secondary text-foreground rounded-lg min-h-11`, иконка `size-5` strokeWidth active 2.5 / inactive 1.6, лейбл `text-[10px]` (active font-semibold, inactive font-medium, цвет `--text-mute`). На `/onboarding` nav скрыт. Бейдж поинтов на Профиле (`bg-primary text-primary-foreground rounded-full h-4 ring-2 ring-background`, ≥1000 → "1.2K").
- AppShell: `min-h-dvh bg-background`, `<main>` padding-bottom `calc(7rem+safe-area)` (под floating nav), desktop `md:pb-0 md:pl-64`. Sidebar (desktop) не на мобайле.
- Активность таба: `/` строго `pathname==='/'`, остальные `startsWith`.
- Мобайл-порт (`app_shell.dart`): Scaffold `extendBody:true`, bottomNavigationBar `Padding(12,0,12,24+bottomInset)` + `_GlassBar` (ClipRRect radius xl=24, BackdropFilter blur 24, height 64, glassBg + border + shadowFloat). Иконки `lucide_icons_flutter` size 22 (web size-5=20 — расхождение, TODO:проверить), лейбл fontSize 11 (web 10 — расхождение TODO:проверить), активный — `surfaceHi` пилюля radius lg=16. AI-ячейка — Sparkles size 24 + 'AI' primary, открывает AI-sheet. Расхождения с вебом: иконка Лента web `Newspaper` vs мобайл `layoutGrid`; нет ProfilePointsBubble; активная пилюля web `bg-secondary` (surfaceHi=`#2B2E36` совпадает), но web inactive hover `bg-secondary/40` — на мобайле нет hover.
# 03 — Лента (feed)

Маршрут `/feed` — глобальная лента чек-инов друзей. Документируются: сам route,
shared-компонент **checkin-card**, механика **infinite-list** и **like**.
(Диалог создания чек-ина и шит «мои чек-ины» документируются отдельно — здесь не описаны.)

Статус порта: **в основном перенесено**. Реализованы `feed_screen.dart`,
`feed_controller.dart`, `checkin_card.dart`, `checkins_repository.dart`,
`checkin_models.dart`, `relative_time.dart`. Открытые расхождения см. в TODO.

---

## Лента (route)
- Источник: `app/(app)/feed/page.tsx`, `features/checkins/components/feed-list.tsx`,
  `features/checkins/components/checkins-infinite-list.tsx`.
  Цель: `lib/features/feed/presentation/feed_screen.dart`,
  `lib/features/feed/application/feed_controller.dart`.
- Достижимость: route внутри группы `(app)` (требует логина — гард на уровне layout-группы;
  в самой `page.tsx` гарда нет). Редиректов внутри страницы нет.
  TODO:проверить — где именно стоит auth-гард `(app)`-группы и есть ли в Flutter-роутере
  редирект неавторизованного на логин для вкладки «Лента».

### Структура (сверху вниз)
- **Контейнер**: `<main>` `container mx-auto max-w-2xl px-4 py-6` —
  центрированная колонка max-width 672px (2xl), горизонтальные отступы 16px, вертикальные 24px.
- **Шапка**: `<h1>` «Лента» — `text-3xl font-bold leading-[1.05] md:text-4xl`, `mb-4`.
  (Это не sticky-header, а обычный заголовок внутри скролла. На мобиле `md:` не применяется → 30px.)
- **Список**: `<FeedList>` → `<CheckinsInfiniteList>` — `flex flex-col gap-4` (зазор 16px между карточками).
- **Низ**: невидимый sentinel `<div className="h-1">` для IntersectionObserver +
  текст «Загружаем...» при догрузке.
- **Скролл**: вертикальный, вся страница (нет вложенного скролл-контейнера).
- **Pull-to-refresh**: в вебе НЕТ. TODO:проверить — нужен ли pull-to-refresh на мобиле
  (в текущем `feed_screen.dart` его нет; визуально оригинал его не имеет, но для мобайл-UX обычно добавляют).
- **Пагинация**: cursor-based (см. ниже).
- **Safe-area / TabBar**: веб не знает про safe-area. В Flutter: `SafeArea(bottom:false)`,
  нижний паддинг списка `120` под навбар (запас под TabBar).

### Компоненты

#### checkin-card (shared)
Источник: `features/checkins/components/checkin-card.tsx`.
Цель: `lib/features/checkins/presentation/checkin_card.dart`. Визуальный спек:
- **Контейнер** `<article>`: `border-border bg-card flex flex-col gap-3 rounded-2xl border p-4`
  — карточка `bg-card` (#1D1F26), бордер `border` (#45474E@45%), скругление `rounded-2xl`,
  внутренний паддинг 16px, вертикальный зазор между секциями 12px (`gap-3`).
- **Шапка** `<header>`: `flex items-center gap-3` (зазор 12px):
  - **Аватар**: `<UserAvatar size="md">` → круглый 40×40 (`size-10`), `bg-secondary` (#2B2E36),
    `ring-1 ring-inset ring-border`, текст `text-foreground font-semibold text-sm`.
    Fallback — инициалы (1 слово → 2 первые буквы UPPER; 2+ слов → первая буква первого и последнего).
    Ссылка `→ /users/{author.id}`.
  - **Имя**: `text-sm font-medium hover:underline`, ссылка `→ /users/{author.id}`.
  - **Место**: под именем, `text-muted-foreground text-xs hover:underline`,
    ссылка `→ /?placeId={place.id}` (на карту с открытым местом).
  - **Время**: `<time>` `ml-auto text-muted-foreground text-xs` — относительное
    («5 минут назад») через `date-fns formatDistanceToNow(ru, addSuffix:true)`.
- **Фото** (опционально, если `photo_feed_url ?? photo_url`):
  `relative aspect-square w-full overflow-hidden rounded-xl`, `<Image fill object-cover>`
  — квадрат во всю ширину, скругление `rounded-xl`, обрезка по cover. `alt = place.name`.
- **Комментарий** (опционально, если `comment`): `<p>` `text-sm leading-relaxed`.
- **Footer** `<footer>`: `flex items-center gap-1`:
  - **Like-кнопка**: `<Button variant="ghost" size="sm" className="gap-1.5">`,
    `disabled` пока mutation в полёте. Иконка `<Heart size-4>` (16px) с
    `transition-colors`; при `is_liked` → `fill-rose-500 text-rose-500` (#F43F5E).
    Счётчик `<span className="text-sm tabular-nums">{likes_count}</span>` (моноширинные цифры).
    `aria-label`: лайкнут → «Убрать лайк», иначе «Лайкнуть».

#### infinite-list (механика)
Источник: `features/checkins/components/checkins-infinite-list.tsx`.
- Принимает `items, hasNextPage, isFetchingNextPage, fetchNextPage, emptyMessage`.
- `items.length === 0` → центрированный текст `emptyMessage`
  (`text-muted-foreground py-12 text-center text-sm`).
- Иначе: `flex flex-col gap-4` карточек, sentinel `<div ref h-1>`, и при `isFetchingNextPage`
  — «Загружаем...» (`text-muted-foreground text-center text-sm`).
- **IntersectionObserver**: `rootMargin: "200px"` — догрузка стартует за 200px до появления sentinel
  на экране; срабатывает только если `hasNextPage && !isFetchingNextPage`.
  В Flutter порт через `ScrollController`: `pixels >= maxScrollExtent - 200`.

### Визуальные токены
- Цвета (CSS → AppColors):
  - `bg-card` #1D1F26 → `AppColors.card`
  - `border-border` #45474E@45% → `AppColors.border`
  - `bg-secondary` (аватар) #2B2E36 → `AppColors.surfaceHi`
  - `text-foreground` #F4F5F9 → `AppColors.foreground`
  - `text-muted-foreground` #A1A4AC → `AppColors.mutedForeground`
  - `text-destructive` #F4514F → `AppColors.destructive`
  - `fill-rose-500/text-rose-500` #F43F5E → `AppColors.rose`
- Радиусы: `rounded-2xl` карточка = 32px (`AppRadius.xl2`); `rounded-xl` фото = 24px (`AppRadius.xl`);
  аватар `rounded-full` = 999.
- Отступы: контейнер `px-4`=16 `py-6`=24; карточка `p-4`=16; зазор карточек `gap-4`=16;
  внутри карточки `gap-3`=12; шапка `gap-3`=12; footer `gap-1`=4; кнопка `gap-1.5`=6;
  заголовок `mb-4`=16.
- Типографика: Geist. `h1` 30px (text-3xl) / 36px (md:text-4xl, на мобиле не применяется),
  `font-bold` (700), `leading-[1.05]`. Имя 14px/medium(500). Место и время 12px. Комментарий 14px/`leading-relaxed` (≈1.5). Счётчик 14px `tabular-nums`. Empty/loading/error 14px.
- Тени: у карточки нет (плоская, на бордере). Glass/shadow-float здесь не используются.
- Бордеры: 1px `border` вокруг карточки; у аватара `ring-1 ring-inset border`.

### Состояния
- **loading** (вся лента, `query.isPending`): НЕ skeleton-карточки, а простой
  центрированный текст «Загружаем ленту...» (`text-muted-foreground py-12 text-center text-sm`).
  Skeleton'ов нет.
- **error** (вся лента, `query.isError`): центрированный текст
  «Не удалось загрузить ленту» (`text-destructive py-12 text-center text-sm`).
  Тоста при ошибке загрузки ленты НЕ показывается (только like-mutation тостит).
- **empty** (`items.length === 0`): текст «Добавьте друзей чтобы видеть их чек-ины»
  (`text-muted-foreground py-12 text-center text-sm`). Иллюстрации НЕТ.
- **fetching-next**: текст «Загружаем...» под списком (`text-muted-foreground text-center text-sm`).
- **success**: список карточек.

### Интеракции и анимации
- **Тап на лайк**: оптимистичный апдейт через `useLikeCheckin` (см. ниже). `transition-colors`
  на иконке (плавная заливка сердца). Кнопка `disabled` пока mutation выполняется.
- **Тап на аватар/имя**: `→ /users/{author.id}` (профиль автора).
- **Тап на место**: `→ /?placeId={place.id}` (карта с открытым местом).
  TODO:проверить — реализованы ли эти переходы во Flutter (в текущем `checkin_card.dart`
  аватар/имя/место НЕ кликабельны, нет навигации на профиль и место).
- **Scroll-load**: автоматическая догрузка при подходе к концу (200px запас).
- **Pull-refresh**: в оригинале отсутствует.
- **Хаптика**: в вебе нет. TODO:проверить — добавлять ли хаптику на лайк в мобиле.
- **Тост**: только на ошибке like-mutation (`showError(error)` → sonner). На мобиле → app_toast.

### Данные / API
- **Лента**: `GET /api/feed/` (DRF CursorPagination). Ответ
  `{next: url|null, previous: url|null, results: CheckIn[]}`.
  cursor-param берётся из `next`-URL через `extractCursor()`:
  ```ts
  new URL(url).searchParams.get("cursor")  // null при ошибке/отсутствии
  ```
  Первый запрос без cursor; следующие — `?cursor=<value>`.
  - hook `useFeed`: `useInfiniteQuery`, `queryKey: ["checkins","feed"]`,
    `initialPageParam: null`, `getNextPageParam: (last) => extractCursor(last.next)`.
- **Like**: `POST /api/checkins/{id}/like/`. **Unlike**: `DELETE /api/checkins/{id}/like/`.
  Бэк возвращает `{checkin_id, is_liked, likes_count}`, но фронт ответ игнорирует
  (оптимистик в кэше делает всё). API-функции возвращают `void`.
- **Нормализация модели** (zod transform / `CheckIn.fromJson`):
  - `user → author`; `public_name → display_name`; `id: number → String` на всех уровнях.
  - `place{lat,lng}` → мини `{id, name, location, primary_vibe:'calm', category:null, thumb_url:null}`
    (UI карточки фактически использует только `id` и `name`).
  - `avatar_url` nullable, дефолт null.
  - `comment` nullable → null; `photo_url` nullable → null; `photo_feed_url` — бэк НЕ отдаёт,
    UI делает fallback `photo_feed_url ?? photo_url`.
  - `likes_count` дефолт 0; `is_liked` nullable → false.
  - `points_delta`, `unlocked_achievements` — для feed-карточки не используются (нужны при создании).
- **Riverpod-провайдеры** (порт): `feedControllerProvider` (@riverpod AsyncNotifier).
  `build()` грузит первую страницу → `FeedState{items, nextCursor}`. `fetchNext()` догружает.
  `checkinsRepositoryProvider` — dio-обёртка над эндпоинтами. `extractCursor` продублирован в репозитории.

### Бизнес-правила и edge-cases
- **Курсор**: если `next === null` → больше страниц нет (`hasNextPage=false`).
  `extractCursor` отдаёт null при некорректном URL или отсутствии параметра.
- **Дедуп**: в вебе явного дедупа нет — react-query просто конкатенирует страницы
  (`pages.flatMap(p => p.results)`). Полагается на стабильность курсора DRF.
  Во Flutter тоже простая конкатенация `[...current.items, ...page.results]`. Дублей при
  стабильном курсоре не ожидается.
- **Повторный лайк**: кнопка `disabled` во время mutation → повторный тап невозможен.
  Оптимистик: `is_liked = !isLiked`, `likes_count += isLiked ? -1 : +1`. При ошибке —
  откат к снапшоту + `showError`. `onSettled` инвалидирует `feed`, `me` и весь `checkins`-ключ.
  Flutter-порт: оптимистичный патч элемента, при ошибке откат конкретного элемента
  (без полной инвалидации — отличие от веба, где `onSettled` рефетчит).
- **Формат времени**: относительный, русская локаль, суффикс «назад».
  Flutter-`relativeTimeRu` повторяет пороги date-fns (меньше минуты / минуту / N минут /
  час / N часов / день / N дней / месяц(ы) / год(ы)) с русским склонением.
- **Обрезка текста**: в вебе комментарий НЕ обрезается (полный текст, `leading-relaxed`).
  Имя/место не обрезаются (CSS не ставит ellipsis). Во Flutter имя и место имеют
  `overflow: ellipsis` (1 строка) — небольшое расхождение, но визуально оправдано на узком экране.
  TODO:проверить — допустимо ли ellipsis для имени/места (в вебе перенос/обрезки нет).
- **likes_count clamp**: оптимистик может уйти ниже 0 при рассинхроне; Flutter клампит к [0, 2^31).
  В вебе клампа нет (но `onSettled` рефетчит и чинит).

### Адаптация под мобайл
- react-query `useInfiniteQuery` → Riverpod `FeedController` (@riverpod AsyncNotifier),
  накапливающий страницы в `FeedState{items, nextCursor, isFetchingNext, hasNextError}`.
- IntersectionObserver(rootMargin 200px) → `ScrollController`: догрузка при
  `pixels >= maxScrollExtent - 200`.
- `hover:underline` → на мобиле hover нет; ссылки → pressed-навигация (InkWell/GestureDetector).
- sonner `showError` → `app_toast`.
- `<Image fill>` next/image → `Image.network(fit: cover)` в `ClipRRect`+`AspectRatio(1)`,
  с `errorBuilder` → `ColoredBox(surfaceHi)`.
- Заголовок `md:text-4xl` не применяется (мобайл) → фиксированный 30px.
- Защита от шторма запросов: добавлен `hasNextError` + кнопка «Не удалось загрузить. Повторить»
  (в вебе react-query сам ретраит/бэкоффит; здесь явный ручной retry, чтобы скролл у края
  не молотил API в цикле). Это осознанное мобайл-дополнение, текст «Повторить» не из оригинала.
  TODO:проверить — финальный текст кнопки ретрая (в оригинале такого UI нет).
# 04 — Events (Афиша + Событие)

Порт фичи `events` из `../frontend/src`. Статус: **портирован** (list + detail + attendance).
Карта-маркер (`event-map-marker`) — задокументирован как визуальный спек, в мобайле **не портирован отдельно** (TODO: проверить, делается ли в рамках фичи map).

Общие источники:
- Веб: `frontend/src/features/events/{api.ts, schemas.ts, query-keys.ts, components/*, hooks/*}`, `frontend/src/app/(app)/events/{page.tsx,[id]/*}`
- Mobile: `lib/features/events/{data,application,presentation}/**`

---

## Афиша (route)
- Источник: `frontend/src/app/(app)/events/page.tsx`, `components/events-list.tsx`, `components/event-card.tsx`, `components/event-date-filter.tsx`, `hooks/use-events-list.ts`
  Цель: `lib/features/events/presentation/events_screen.dart`, `presentation/widgets/event_card.dart`, `application/event_date_filter.dart`, `application/events_list_controller.dart`
- Достижимость: таб-роут афиши (в TabBar). Без гардов/редиректов. Vibe-фильтр в вебе шарится с картой через URL `?vibes=` (`useVibeFilter`); date-фильтр локальный (useState, НЕ в URL — «не плодим шесть query-параметров»). Параметров маршрута нет.

### Структура (сверху вниз)
- Контейнер веб: `mx-auto max-w-6xl flex-col gap-4 px-4 py-4 pb-24`. Mobile: `ListView` padding `fromLTRB(16,16,16,120)` (px-4/py-4/pb-24), `SafeArea(bottom:false)`.
- Шапка `header gap-3`: `h1` «Афиша» (`text-3xl md:text-4xl font-bold leading-[1.05]`; mobile fontSize 30 / w700 / height 1.05) + ряд date-чипов.
- Date-фильтр: горизонтально-скроллируемый ряд чипов (`flex gap-2 overflow-x-auto`, скроллбар скрыт). Mobile — `SingleChildScrollView(horizontal)` + `Row`, gap 8.
- Список: веб `grid gap-4 sm:grid-cols-2 lg:grid-cols-3`. Mobile — **один столбец** (`Column`, gap-4 = 16 между карточками) внутри общего `ListView`.
- Низ: сентинел `h-1` (IntersectionObserver) + спиннер догрузки. Mobile — слушатель `ScrollController`.
- Скролл: вертикальный, весь экран. Pull-refresh: **в вебе НЕТ**, в mobile тоже НЕ добавлен (TODO: проверить, нужен ли RefreshIndicator — по правилу 1:1 оставлено как в оригинале).
- Пагинация: бесконечная (infinite scroll), offset-based (LimitOffsetPagination). Веб — IntersectionObserver `rootMargin:200px`; mobile — префетч при `pixels >= maxScrollExtent - 200`.
- Safe-area: учтена сверху; снизу pb-24/120 запас под TabBar.

### Компоненты
**event-card** (`event-card.tsx` → `event_card.dart`):
- Обёртка `Link`→`InkWell` (`context.push('/events/{id}')`), `rounded-2xl bg-card`. Обычная: `border border-border`, hover `border-primary/60`. Featured (первая при total ≥ 3): `rounded-3xl ring-1 ring-border/40`, hover `ring-primary/40`, + двойной radial-gradient vibe-цветов на контент-блоке.
- Обложка `aspect-[16/9] bg-secondary`: фото (`object-cover`, hover scale-105) ИЛИ плейсхолдер с иконкой `Calendar size-12` (48) цвет muted.
- Price-бейдж: `absolute right-2 top-2`, `bg-background/85 backdrop-blur-md`, `rounded-full px-2.5 py-1`, `text-mono-label`, цвет foreground. Показывается только если `price != null` (бэк не отдаёт → всегда null на pre-MVP).
- Контент `p-4 gap-2`: заголовок `text-base font-semibold leading-snug line-clamp-2`; vibe-бейджи (до 3, `slice(0,3)`) — `rounded-full px-2 py-0.5 text-[10px] font-medium text-background`, фон = `VIBE_COLORS[v].value`; мета `text-xs muted gap-1`: Calendar (mono date), MapPin (`place.name` или «Локация в описании», truncate), Users (mono `{going} идут · {interested} интересно`).
- Mobile-нюанс radius: normal `rounded-2xl`=32 (AppRadius.xl2), featured `rounded-3xl`=24 (AppRadius.xl) — комментарий в коде: rounded-3xl в @theme не переопределён → дефолт Tailwind v4 = 1.5rem = 24.

**event-date-filter** (`event-date-filter.tsx` → `event_date_filter.dart` + `_DateFilterChips`/`_ToggleChip` в `events_screen.dart`):
- 4 пресета (`ToggleChip`): `today`/«Сегодня», `week`/«Неделя», `month`/«Месяц», `all`/«Все». Старт — `week`.
- Чип (ToggleChip size md): `px-4 py-1.5 rounded-full text-sm font-medium`, `duration-200`. Active: `bg-primary text-primary-foreground border-primary`. Inactive: `bg-secondary/60 text-foreground border-border`.

**attendance-button** — см. в Событии.
**event-map-marker** — см. отдельную секцию ниже.

### Визуальные токены
- bg-card/surface `#1D1F26` → `AppColors.card`; bg-secondary/surface-hi `#2B2E36` → `AppColors.secondary`/`surfaceHi`; background `#0B0D13` → `AppColors.background`; foreground `#F4F5F9`; muted-foreground `#A1A4AC` → `AppColors.mutedForeground`; primary/lime `#B0EE65`; border `#45474E@45%`.
- VIBE-бейджи: цвет = `VIBE_COLORS[v].value` (OKLCH), текст `text-background`. Лейблы: calm Спокойно, active Движ, productive Продуктивно, romantic Романтично, musical Музыка, gaming Игры, networking Нетворкинг. (В mobile через `Vibe.color`/`Vibe.label`.) TODO: проверить — в вебе VIBE_COLORS НЕ содержит `romantic`/совпадение с заданием: фактически 7 вайбов, но в vibe-colors.ts перечислено 7 (calm/active/productive/romantic/musical/gaming/networking) — порядок и значения как в файле.
- Радиусы: rounded-lg=16, xl=24, 2xl=32, full=999, md=12, sm=8. Card normal=32, featured=24, бейдж/чип=full.
- Отступы: p-4=16, gap-4=16, gap-3=12, gap-2=8, gap-1.5=6, gap-1=4, py-1.5=6, px-4=16, px-2.5=10, py-1=4, px-2=8, py-0.5=2.
- Типографика: Geist; h1 `text-3xl`(30) bold leading-1.05; заголовок карточки `text-base`(16) semibold leading-snug(1.375); мета `text-xs`(12); `.text-mono-label` = Geist Mono UPPERCASE ls .08em → в mobile date-строки помечены `FontFeature.tabularFigures()` (TODO: проверить — mono-label подразумевает моноширинный шрифт + uppercase + letter-spacing .08, в mobile применены только tabular figures; uppercase/ls не воспроизведены для мета-строк).
- Тени: shadow-float / shadow-glow-accent в карточке афиши НЕ используются (только hover border/ring).
- Бордеры: `border-border` (1px), featured `ring-border/40`.

### Состояния
- **loading** (список): веб — центрированный `Loader2 animate-spin size-6` muted, `py-10`. Mobile — `CircularProgressIndicator(strokeWidth:2, color:mutedForeground)` 24×24, `py-10`.
- **empty**: текст «Событий не найдено. Попробуйте сменить фильтры.» (`text-sm muted py-10 center`).
- **error**: текст «Не удалось загрузить события» (`text-sm muted py-10 center`). Нет ретрая на уровне всего списка.
- **догрузка (next page)**: спиннер `size-5` `py-6`. Mobile добавил состояние `hasNextError` → кнопка «Не удалось загрузить. Повторить» (в вебе такого явного UI нет — IntersectionObserver просто перестаёт триггерить; mobile-улучшение чтобы не молотить запросы в цикле).
- **success**: грид/колонка карточек, первая featured при total ≥ 3.

### Интеракции и анимации
- Тап карточки → `/events/{id}` (push, нативный back-стек).
- Date-filter switch: `onChange(preset, range)` → `setPreset` + `setDate` (веб); mobile `setState(_preset)` → пересоздаёт `eventsListControllerProvider(preset)` (family = новый queryKey).
- Hover (веб: scale-105 обложки, border/ring) → в mobile InkWell ripple (hover→pressed).
- Чип: `duration-200` transition фона/бордера.
- Хаптика: нет.

### Данные / API
- **list**: `GET /api/events/` — query: `bbox` (csv, только карта), `vibes` (repeat), `from`/`to` (ISO date range), `offset` (курсор из next-URL). Пагинация: DRF `LimitOffsetPagination` → `{count?, next, previous, results[]}`. Курсор: `extractCursor(next)` достаёт `?offset=` (mobile: `extractEventsOffset`, query-param `offset`; **внимание**: веб `buildQuery` кладёт `cursor` как `offset`, но `extractCursor` читает `cursor` из next-URL — в mobile исправлено на `offset`. TODO: проверить, какой параметр реально отдаёт бэк в next).
- **detail**: `GET /api/events/{id}/` → `eventDetailSchema`.
- **attendance**: `GET /api/events/{id}/attendance/` (состояние), `POST` (отметить «иду», идемпотентно), `DELETE` (отменить, идемпотентно). Все возвращают `attendanceStateSchema = {is_going, attendees_count:number, friends_attending[]}`.
- Date-фильтр кодируется: `presetToRange` → `{from,to}` ISO (UTC, `.toISOString()`); `today`=startOfDay..endOfDay, `week`=startOfDay..endOfWeek(weekStartsOn:1), `month`=startOfDay..endOfMonth, `all`=null (параметры не отправляются).
- → Riverpod-провайдеры:
  - `eventsRepositoryProvider` (dio).
  - `eventsListControllerProvider(DateFilterPreset)` — AsyncNotifier family ≈ `useEventsList` (useInfiniteQuery). Накапливает страницы, `fetchNext()`/`retryNext()`.
  - `eventDetailControllerProvider(String id)` — AsyncNotifier family ≈ `useEventDetail` (staleTime 30s в вебе; mobile без явного stale).
  - `useEvents` (карта, bbox + debounce 250) — **НЕ портирован** в этой фиче (относится к map). TODO: проверить.

### Бизнес-правила и edge-cases
- Прошедшие события: фильтр всегда `from = startOfDay(now)` → прошедшие сегодня события (но позже now) попадают; вчерашние отсекаются. `all` показывает всё.
- Схема толерантна: бэк отдаёт минимум (`id,title,starts_at,ends_at,cover_url,place{id,name},location`), UI ждёт много — недостающее через optional+default (`vibes=[]`, `category='other'`, `attendees_count={going:0,interested:0}`, `organizer='Без организатора'`, `price=null`, `user_rsvp=null`).
- `attendees_count`: бэк отдаёт `number` (только going) ИЛИ объект → `attendeesCountFlexible` нормализует в `{going, interested}`.
- `cover_url`: пустая строка `''` → нормализуется в `null` (показывается плейсхолдер).
- `place`: мини-объект `{id,name}` без location/vibes; на карте координаты берутся `place.location ?? location`, маркер скрыт если null или (0,0).
- attendance-гейт: кнопка показывается всегда; авторизация неявная — API требует Bearer, при 401 упадёт в error/тост (RSVP «за фича-флагом» по комментарию схемы; UI кнопку рендерит безусловно).
- id: union(number|string) → всегда нормализуется в `String`.

### Адаптация под мобайл
- URL-state vibe-фильтра (`?vibes=`, шарится с картой) → в mobile это Riverpod-провайдер фильтра вайбов (фича map); date-фильтр → локальный `setState` пресета (как useState в вебе).
- Грид `sm:grid-cols-2 lg:grid-cols-3` → один столбец на мобиле.
- hover (scale/border/ring) → InkWell ripple (pressed).
- sonner-тосты → `app_toast` (см. деталь).
- IntersectionObserver → `ScrollController` listener (порог 200px).

---

## Событие (route)
- Источник: `frontend/src/app/(app)/events/[id]/page.tsx`, `[id]/loading.tsx`, `[id]/error.tsx`, `components/event-detail-view.tsx`, `components/attendance-button.tsx`, `hooks/use-event-detail.ts`, `hooks/use-attendance.ts`
  Цель: `lib/features/events/presentation/event_detail_screen.dart`, `presentation/widgets/attendance_button.dart`, `presentation/event_date_format.dart`, `application/event_detail_controller.dart`
- Достижимость: маршрут `/events/{id}` (push с карточки/маркера). Параметр пути `id` (string). Нет гардов; контент требует JWT (Bearer) — при отсутствии доступа → error-state.
- Metadata (веб): статичный title `Событие #{id}` (нет публичного эндпоинта для server-fetch) — в mobile неактуально.

### Структура (сверху вниз)
- Контейнер веб: `mx-auto max-w-3xl flex-col gap-4 px-4 py-4 pb-24`. Mobile: `ListView` `fromLTRB(16,16,16,120)`, `SafeArea(bottom:false)`.
- Ghost-кнопка «← К афише» (`Button ghost sm w-fit` → `Link /events`). Mobile: `TextButton` `context.go('/events')`, выровнен влево, shrinkWrap.
- Тело (`EventDetailView`, `article gap-5`):
  - Cover `aspect-[16/9] rounded-2xl bg-secondary` (только если `cover_url`), `priority`.
  - Заголовок `h1 text-2xl font-semibold leading-tight`.
  - Vibe-бейджи (`flex-wrap gap-1.5`) — `rounded-full px-2.5 py-0.5 text-xs font-medium text-background`.
  - Мета (`text-sm muted gap-2`): Calendar (`EEE, d MMM · HH:mm` [– endLabel `HH:mm`], mono); MapPin → `Link /?placeId={place.id}` (`place.name`, truncate, hover underline); Users (going идут [· interested интересно] [· из друзей: A, B, C и ещё N]); price `font-medium text-foreground` если есть.
  - Кнопка attendance (`w-full`).
  - Организатор: `border-y border-border py-3`, аватар sm + «Организатор» (`text-xs muted`) + `Link /users/{organizer.id}` (`text-sm font-medium`).
  - Описание `whitespace-pre-wrap text-sm leading-relaxed` (если есть).
  - Кнопка «Открыть на сайте» (`Button outline w-full`, иконка ExternalLink) → `<a target=_blank>` если `url`.
- Скролл вертикальный; pull-refresh нет; pb-24/120 под TabBar; safe-area сверху.

### Компоненты
**attendance-button** (`attendance-button.tsx` → `attendance_button.dart`):
- Props: `eventId`, `isGoing`. `w-full gap-1.5`.
- Состояния:
  - going=true → `variant=default` (filled лайм), текст «Идёте», иконка Check.
  - going=false → `variant=outline`, текст «Иду», иконка Check.
  - pending (`mut.isPending`) → иконка `Loader2 animate-spin size-4`, `disabled`.
- Mobile: `FilledButton`(going) / `OutlinedButton`(не going); pending → `CircularProgressIndicator(strokeWidth:2)` 16×16 + `onPressed:null`. Локальный `_pending` в `_AttendanceSection` (стейт уже флипнут оптимистично в контроллере, но кнопка показывает спиннер пока летит запрос).

**event-map-marker** (`event-map-marker.tsx` → **НЕ портирован отдельно**, относится к фиче map):
- `Marker` (react-map-gl) по `place.location ?? location`; скрыт если null или (0,0). `zIndex:5` (выше place-маркеров).
- Вид: `size-8 rounded-full bg-primary text-primary-foreground border-2 border-background shadow-lg`, иконка `Calendar size-4 text-white`, hover `scale-110`. `title = event.title`.
- onClick: `stopPropagation` + `router.push('/events/{id}')`.
- TODO: проверить — портируется ли в `lib/features/map/**` (маркер события на карте).

### Визуальные токены
- Те же, что в Афише. Cover `rounded-2xl`=32 (AppRadius.xl2). bg-secondary `#2B2E36`.
- Заголовок `text-2xl`(24) semibold leading-tight(1.25). Vibe-бейдж detail `text-xs`(12) `px-2.5 py-0.5`.
- Мета icon `size-4`(16). Организатор-блок border-y `border-border`.
- Описание `leading-relaxed`(1.625).
- Кнопки attendance/«Открыть на сайте»: высота h-11=44 (где задано в mobile error-кнопках).

### Состояния
- **loading**:
  - `loading.tsx` (route-level, веб): `space-y-6 p-6` — Skeleton `h-8 w-32` (кнопка назад), cover `aspect-video rounded-2xl`, `h-9 w-3/4`, ряд 2 chip-skeleton (`h-6 w-24/w-32 rounded-full`), `h-20`, `h-10 w-40 rounded-lg`.
  - `event-detail-view` (компонент-level): `space-y-4` — cover `h-64 rounded-2xl`, `h-8 w-2/3`, `h-4 w-1/2`, `h-32`.
  - Mobile `_DetailSkeleton` повторяет компонент-вариант (cover aspect-video rounded-2xl, h-8 w-2/3, h-4 w-1/2, h-32), skeleton-фон = `surfaceHi`, radius md. Кнопка «← К афише» рендерится над `when()`, всегда видна.
- **empty**: не применимо (одна сущность).
- **error**:
  - `error.tsx` (route ErrorBoundary, веб): `max-w-3xl items-center py-16 center` — `h1 text-xl font-semibold text-white` «Не удалось загрузить событие», `p text-sm muted` «Возможно, оно было удалено или у тебя нет доступа.», 2 кнопки: `Повторить` (outline, `reset()`) + `К афише` (default, `Link /events`). Sentry.captureException.
  - `event-detail-view` (компонент): просто `p muted py-10 center` «Не удалось загрузить событие».
  - Mobile `_DetailError`: повторяет route-вариант (заголовок text-xl + пояснение + «Повторить» `ref.invalidate(detailProvider)` / «К афише» `context.go`). Кнопки min h-44.
- **success**: полное тело статьи.

### Интеракции и анимации
- attendance toggle: **оптимистичный** (веб `useAttendance.onMutate` патчит кэш detail + list + map по `eventsKeys.all`, откат `onError`, синхронизация `onSuccess` из ответа сервера, `onSettled` invalidate всех `events`). Mobile `toggleAttendance`: оптимистично патчит `isGoing`+going-счётчик, на успехе синхронизирует из `AttendanceState`, на ошибке откат + rethrow + тост, в конце `ref.invalidate(eventsListControllerProvider)`.
- Тап «Открыть на сайте» → внешний браузер (`launchUrl externalApplication`), при неудаче — `showErrorToast('Не удалось открыть ссылку')`.
- Тап MapPin → `/?placeId={id}` (веб). TODO: проверить — реализован ли в mobile переход на карту по place (в `_MetaRow` место рендерится как обычный текст, без onTap).
- Тап организатора → `/users/{id}` (веб). TODO: проверить — в mobile организатор-блок без navigation (displayName как текст, не Link).
- Share: явной share-кнопки НЕТ ни в вебе, ни в mobile (расшаривание = копирование URL в вебе). TODO: проверить, нужна ли нативная Share-кнопка в mobile.
- Тосты: sonner → `app_toast` (`showErrorToast`). Хаптика: нет.

### Данные / API
- detail: `GET /api/events/{id}/` → `EventDetail` (поля list + `description`, `created_at`, + дефолты `organizer`, `url`, `is_going`, `friends_attending`).
- attendance: `GET`/`POST`/`DELETE /api/events/{id}/attendance/` → `AttendanceState {is_going, attendees_count(number), friends_attending[]}`.
- → провайдеры: `eventDetailControllerProvider(id)` (build = fetchEventDetail; `toggleAttendance(going)` = POST/DELETE). `fetchAttendance` (GET) — в репозитории есть, но в detail-контроллере не вызывается (detail уже несёт `is_going`/`friends_attending`). TODO: проверить — нужен ли отдельный GET attendance (в вебе `useAttendance` его тоже не дёргает, состояние из detail).

### Бизнес-правила и edge-cases
- `is_going` приходит в detail (default false); list-API его не отдаёт (оптимистичный патч ориентируется на going-счётчик).
- `friends_attending`: до 3 имён + «и ещё N». interested показывается только если > 0.
- Откат RSVP при ошибке сети; идемпотентность гарантирует бэк (повторный POST не 409).
- `place.id` строкой; ссылка на карту/юзера по строковому id.
- url/description/price/cover_url могут быть null → соответствующие блоки скрыты.

### Адаптация под мобайл
- Route-level `loading.tsx`/`error.tsx` (Next ErrorBoundary/Suspense) → встроены в `AsyncValue.when()` экрана (`_DetailSkeleton`/`_DetailError`).
- `Link` → `context.go`/`context.push`; внешний `url` → `url_launcher`.
- hover underline на месте/организаторе → pressed (если будет navigation; сейчас в mobile эти переходы не реализованы — см. TODO выше).
- sonner → `app_toast.showErrorToast`.
- `next/image priority` → `Image.network` с errorBuilder (плейсхолдер скрывается).
# 05 — Friends (Друзья, профиль пользователя, редактирование профиля)

Порт-спека фичи `friends`: маршрут списка друзей, маршрут чужого профиля
`/users/[id]`, кнопка дружбы, поиск пользователей, sheet редактирования
профиля, vibe-match.

Источники истины:
- `../frontend/src/app/(app)/friends/page.tsx`, `loading.tsx`
- `../frontend/src/app/(app)/users/[id]/page.tsx`, `loading.tsx`, `error.tsx`
- `../frontend/src/features/friends/api.ts`, `schemas.ts`, `query-keys.ts`, `hooks.ts`
- `../frontend/src/features/friends/components/*`
- `../frontend/src/features/friends/lib/vibe-match.ts`
- `../frontend/src/features/map/lib/vibe-colors.ts` (getProfileGradient)
- `../frontend/src/components/brand/user-avatar.tsx`

## Статус порта (mobile)

Уже портировано (lib/features/friends/):
- `data/friends_models.dart` — PublicUser, Friendship (fromIncoming/fromOutgoing/fromFriendItem), Paginated, enum FriendshipStatus. ОК.
- `data/friends_repository.dart` — search, friends, incoming, outgoing, send/accept/decline/cancel/remove, extractOffset. ОК.
- `application/friends_controllers.dart` — FriendsListController, Incoming/Outgoing, SearchUsersController, FriendsActions, FriendshipIdLookup. ОК (только списки/заявки/поиск).
- `presentation/friends_screen.dart` — surface (1) Друзья.
- `presentation/widgets/`: friends_list, search_users_panel, user_card, friendship_button.

НЕ портировано (требует создания) — TODO:
- surface (2) Профиль пользователя `/users/[id]` (нет screen).
- surface (3) profile-edit-sheet (нет).
- `UserProfile` модель (friends_count, checkins_count, friendship_status='self', preferred_vibes) — в моделях нет.
- `fetchUserProfile`, `updateMe` в repository — нет.
- провайдер `userProfileProvider` + `updateMeController` — нет.
- ProfileHeader виджет — нет.
- vibe-match (`vibeMatchPercent`) + VibeMatchRing — нет.
- getProfileGradient порт — TODO:проверить, есть ли он уже в lib/features/map (в этой фиче отсутствует).

---

## Друзья (route)
- Источник: `app/(app)/friends/page.tsx`, `friends/loading.tsx`
  Цель: `lib/features/friends/presentation/friends_screen.dart` (портировано)
- Достижимость: маршрут `/friends` внутри `(app)` — за auth-гардом группы `(app)`.
  Параметров нет. Self-логики нет (свой профиль здесь не открывается).

### Структура (сверху вниз)
1. Контейнер `max-w-3xl`, `p-4` (16), вертикальный гэп `space-y-6` (24).
2. Заголовок h1 «Друзья»: `text-3xl` (mobile), `font-bold`, `leading-[1.05]`.
   (web имеет `md:text-4xl` — на мобиле берём 3xl.)
3. `SearchUsersPanel` — поиск пользователей (см. компонент).
4. Tabs (`defaultValue="friends"`), `TabsList` — grid из 3 равных колонок:
   - «Друзья» + Count-бейдж (сумма по всем страницам).
   - «Входящие» + Count.
   - «Исходящие» + Count.
5. Контент таба `mt-4` (16): `FriendsList` с render-функцией `UserCard`.
   - friends: action = FriendshipButton(size=sm, status=friends, friendshipId=item.id).
   - incoming: action = два IconButton (Check accept / X decline) `gap-2`.
   - outgoing: action = OutlineButton «Отменить».
- Скролл: вертикальный весь экран. Pull-refresh — web не имеет, mobile добавить
  через RefreshIndicator (инвалидирует активный таб). Пагинация: бесконечный
  скролл через sentinel/IntersectionObserver (FriendsList) → на mobile
  ScrollController + fetchNextPage. Safe-area: учесть низ (таб-бар приложения).

### Count-бейдж
`countAll(data)` = сумма `results.length` по всем страницам инфинит-кеша.
`Count`: если value===0 → не рендерится; иначе `ml-1 rounded-full bg-muted px-2 text-xs`.

---

## Профиль пользователя (route)
- Источник: `app/(app)/users/[id]/page.tsx`, `users/[id]/loading.tsx`, `users/[id]/error.tsx`
  Цель: `lib/features/friends/presentation/user_profile_screen.dart` (TODO: создать)
- Достижимость: маршрут `/users/:id` за auth-гардом `(app)`. Параметр `id`
  парсится `Number.parseInt(params.id, 10)`.
  - Если `id` НЕ конечное число → экран с текстом `text-destructive`
    «Некорректный ID пользователя» (контейнер max-w-3xl p-4). Никаких запросов.
  - **Self-редирект**: если `data.friendship_status === "self"` →
    `router.replace("/profile")` и `return null`. На mobile:
    `context.go('/profile')` (replace) сразу после получения данных.

### Структура (сверху вниз)
1. Контейнер `max-w-3xl`, `space-y-6` (24), `p-4` (16).
2. `ProfileHeader` (см. компонент) — баннер с градиентом, аватар, имя+статус,
   bio, статы (Друзей/Чек-инов/PointsBadge), слот action = FriendshipButton
   (size=default).
   - Передаётся: displayName, avatarUrl, bio, stats{friends, checkins, points},
     status, topVibes = preferred_vibes.slice(0,3).
3. Секция вайбов — рендерится **только если** `theirVibes.length > 0`:
   `rounded-2xl border bg-card p-5`, `space-y-4`.
   - Если `match !== null`: ряд `flex items-center gap-4` →
     `VibeMatchRing(value=match)` + колонка (`.text-mono-label` «Совпадение
     вайбов» + `text-sm font-medium` фраза `matchPhrase(match)`).
   - Если `match === null` (у одного из юзеров нет вайбов): `.text-mono-label`
     «Вайбы».
   - Ниже: `flex flex-wrap gap-2` из `VibeBadge` по каждому вайбу.

### VibeMatchRing (SVG-кольцо прогресса)
- Параметры: `size=72`, `stroke=7`, `r=(72-7)/2=32.5`,
  `circumference=2πr≈204.2`, `offset = circumference * (1 - value/100)`.
- Фон-кольцо: stroke `color-mix(in oklab, var(--primary) 18%, transparent)`
  (= AppColors.primary @18%).
- Прогресс-кольцо: stroke `var(--primary)` (= AppColors.primary), `strokeLinecap=round`,
  повёрнут `-rotate-90` (старт сверху), `strokeDasharray=circumference`,
  `strokeDashoffset=offset`.
- В центре: `text-sm font-semibold tabular-nums` → «{value}%».
- Mobile: CustomPainter (две дуги) либо CircularProgressIndicator + центр-текст.

### matchPhrase(value)
- `>= 67` → «На одной волне».
- `>= 34` → «Есть общие вайбы».
- иначе → «Разные волны».

---

## Редактирование профиля (sheet)
- Источник: `features/friends/components/profile-edit-sheet.tsx`
  Цель: `lib/features/friends/presentation/widgets/profile_edit_sheet.dart` (TODO: создать)
- Достижимость: НЕ маршрут — `Sheet` (props `open`, `onOpenChange`,
  `defaultValues: Partial<ProfileEditInput>`). Открывается с self-профиля
  (`/profile`, см. фичу profile). На mobile → `showModalBottomSheet` или
  полноэкранный диалог.
- UX-стратегия web: mobile (<sm) — полноэкранный (`!w-full !max-w-none h-svh
  rounded-none border-0`); desktop (sm+) — side-sheet справа `max-w-md`,
  `rounded-l-xl border-l`. На Flutter: полноэкранный/высокий bottom-sheet.
  `showCloseButton={false}` — крестика нет, закрытие через «Назад к профилю».

### Структура (сверху вниз)
1. Header: Ghost-кнопка `«← Назад к профилю»` (`-ml-2 mb-2 self-start`, иконка
   ArrowLeft `size-4 mr-1`) → onOpenChange(false). Дисейблится при busy.
2. SheetTitle «Редактировать профиль».
3. SheetDescription «Аватар, имя, био и AI-предпочтения.».
4. Форма (`flex-1 space-y-4 overflow-y-auto px-4`):
   - **Аватар**: `ImagePicker(purpose="avatar", label="Аватар", rounded)`.
     onChange → field + инвалидация ME_QUERY_KEY.
   - **Имя** (`display_name`): Label «Имя», Input placeholder «Как вас видят
     другие», `autoComplete=off`. Ошибка `text-sm text-destructive`.
   - **О себе** (`bio`): Label «О себе», Textarea `rows=4 maxLength=280`,
     placeholder «Несколько слов о себе».
   - **Вайбы**: Label «Вайбы ({n} / 5)», `VibeSelector(max=5, size=sm)`.
   - **Об интересах** (`ai_context`): Label «Об интересах (необязательно)»,
     Textarea `rows=3 maxLength=500`, placeholder «Что AI должен знать о тебе»,
     счётчик `{len} / 500` (`text-muted-foreground text-xs`).
5. Footer (`flex-col-reverse gap-2 sm:flex-row sm:justify-end`):
   - OutlineButton «Отмена» → onOpenChange(false), disabled при busy.
   - SubmitButton «Сохранить» / «Сохраняем…» при busy.

### Валидация (profileEditSchema)
- `display_name`: trim, min 2 («Минимум 2 символа»), max 32 («Максимум 32 символа»).
- `bio`: trim, max 280 («Максимум 280 символов»), default "".
- `avatar_url`: string, default "".
- `preferred_vibes`: array(vibe), max 5, default [].
- `ai_context`: trim, max 500 («Максимум 500 символов»), default "".

### Отправка (updateMe)
- PATCH `api/users/me`. SPEC-MISMATCH (FOLLOWUPS #31): актуальный `../frontend/src/features/friends/schemas.ts` НЕ шлёт avatar на PATCH /me — аватар меняется отдельным upload-флоу. Mobile-реализация (`profile_repository.dart`): `avatar_asset_id` шлётся ТОЛЬКО когда в `avatar_url` есть asset_id (`/\/avatars\/(\d+)\//`); пустой URL — поле НЕ шлётся (убран `null`-сброс во избежание случайного обнуления). Контракт mobile↔бэк сверить после медиа-пайплайна.
- Остальные поля (`display_name`, `bio`, `preferred_vibes`, `ai_context`)
  идут как есть. Ответ парсится `userSchema` (auth). При успехе:
  `qc.setQueryData(["me"], user)` + тост «Профиль обновлён», закрытие sheet.

---

## Компоненты

### user-card
- Источник: `components/user-card.tsx` → `presentation/widgets/user_card.dart` (портировано)
- Контейнер: `flex items-center gap-3 rounded-lg border bg-card p-3`,
  `transition-colors hover:bg-accent/30` (на mobile → InkWell/pressed).
- Слева кликабельная зона (если есть `href`) → Link на `/users/{id}`:
  - UserAvatar `h-10 w-10 shrink-0`.
  - Колонка `min-w-0 flex-1`: строка имя+статус (`flex items-center gap-2`):
    имя `min-w-0 truncate font-medium`, StatusBadge `iconOnly shrink-0`;
    ниже bio `truncate text-sm text-muted-foreground` (если есть).
- Справа: слот `action` (`shrink-0`).
- Статус: `user.status ?? deriveStatusFromPoints(user.points)`.

### friendship-button
- Источник: `components/friendship-button.tsx` → `presentation/widgets/friendship_button.dart` (портировано)
- Props: `userId`, `status: FriendshipStatus`, `friendshipId: number|null`,
  `size: "default"|"sm"`.
- `effectiveId = friendshipId ?? lookupId` (lookupId — поиск в кеше
  outgoing/incoming через FriendshipIdLookup, бэк-долг #5).
- Состояния:
  - `self` → не рендерится (null).
  - `none` → primary Button «Добавить в друзья» (default) / «Добавить» (sm),
    иконка UserPlus только на default. onClick send.mutate(userId), disabled при pending.
  - `pending_outgoing` → OutlineButton «Отменить заявку»/«Отменить», иконка X
    (default). cancel.mutate({requestId: effectiveId, userId}), disabled если
    `!effectiveId || pending`.
  - `pending_incoming` → ряд `gap-2`: primary «Принять» (иконка Check на
    default) + (только на default) Outline «Отклонить». accept/decline по
    effectiveId, disabled если `!effectiveId || pending`.
  - `friends` → OutlineButton «Удалить из друзей»/«Удалить» (иконка UserMinus
    на default) → открывает AlertDialog подтверждения:
    - Title «Удалить из друзей?», Description «Заявку можно будет отправить
      заново в любой момент.», Cancel «Отмена», Action «Удалить» → remove.mutate(userId).
- Размеры кнопок: default → btnSize=default, showIcon=true; sm → btnSize=sm, showIcon=false.

### search-users-panel
- Источник: `components/search-users-panel.tsx` → `presentation/widgets/search_users_panel.dart` (портировано)
- Стейт: локальный `query` (TextField), `debouncedQuery = useDebouncedValue(query, 300)`.
- `effectiveQuery = query.trim().length < 2 ? query : debouncedQuery` —
  дебаунс применяется ТОЛЬКО когда query валиден (>=2); при стирании ниже 2
  символов плейсхолдер появляется мгновенно (без 300мс залипа).
- `hasQuery = effectiveQuery.trim().length >= 2`.
- Вызывает `useSearchUsers(effectiveQuery)` (enabled при >=2 символов).
  Дополнительно прелоадит `useOutgoingRequests()` и `useIncomingRequests()`
  (для FriendshipIdLookup-фолбэка кнопок).
- UI:
  - Инпут с иконкой Search (`absolute left-3 ... text-muted-foreground`,
    `pl-9`), placeholder «Поиск пользователей…».
  - `!hasQuery` → текст «Введите минимум 2 символа.» (muted).
  - pending → 3 скелетона `h-16 rounded-lg`.
  - error → «Ошибка поиска» (destructive).
  - results пусто → «Никого не нашли» (muted).
  - success → список UserCard (href `/users/{id}`, action FriendshipButton size=sm).

### profile-header
- Источник: `components/profile-header.tsx` → ProfileHeader (TODO: создать)
- Контейнер: `relative overflow-hidden rounded-2xl border bg-card p-6`,
  `backgroundImage = getProfileGradient(topVibes)` (vibe-градиент, см. ниже).
- Контент `relative flex flex-col gap-6 sm:flex-row sm:items-start`:
  - UserAvatar `h-24 w-24 shrink-0` (96px).
  - Колонка `flex-1 space-y-3`:
    - Строка `flex flex-wrap items-center gap-2`: h1 имя (`text-3xl font-bold
      leading-[1.05]`, web `md:text-4xl`) + StatusBadge.
    - bio (если есть): `mt-1 text-muted-foreground`.
    - Статы `flex flex-wrap items-center gap-4 text-sm`:
      Stat «Друзей»=friends, Stat «Чек-инов»=checkins, затем PointsBadge
      (+ optional pointsExtra).
    - action-слот `pt-2`.
- Stat: число `text-lg font-semibold`, label `text-xs uppercase tracking-wide
  text-muted-foreground`.
- `effectiveStatus = status ?? deriveStatusFromPoints(stats.points)`.
- Props: displayName, avatarUrl, bio, stats, status?, topVibes (default []),
  action, animatePoints (default false; для self — анимация PointsBadge),
  pointsExtra?.

### user-avatar
- Источник: `components/brand/user-avatar.tsx` → `core/widgets` или brand (TODO:проверить наличие в mobile)
- Круглый аватар: `relative inline-flex shrink-0 items-center justify-center
  overflow-hidden rounded-full`, фон `bg-secondary` (surface-hi), текст
  `font-semibold text-foreground`, кольцо `ring-1 ring-inset ring-border`.
- `active` → `ring-2 ring-primary ring-offset-2 ring-offset-background`.
- Размеры: sm=32 (text-xs), md=40 (text-sm), lg=48 (text-base), xl=64 (text-xl).
  В friends используются классы `h-10 w-10` (card), `h-24 w-24` (header) — на
  mobile передаются явным размером.
- Без src → инициалы (`getInitials`): пусто→«?»; 1 слово → первые 2 буквы upper;
  2+ слов → первая буква первого + первая буква последнего, upper.

---

## Визуальные токены

Цвета (CSS .dark → AppColors):
- background `#0B0D13`; `--card`/`--muted` surface `#1D1F26`;
  `--secondary`/surface-hi `#2B2E36`; popover `#16181F`.
- foreground `#F4F5F9`; muted-foreground/text-dim `#A1A4AC`; text-mute `#666970`.
- primary/accent/lime `#B0EE65`; primary-foreground `#0C1503`;
  destructive `#F4514F`; border `#45474E` @45%.
- Кольцо vibe-match: фон = primary @18%, прогресс = primary.

Радиусы (→px):
- `rounded-lg` = 16 (user-card, search-скелетоны, кнопки).
- `rounded-xl` = 24 (скелетоны списка, sheet `rounded-l-xl`).
- `rounded-2xl` = 32 (ProfileHeader, секция вайбов, loading skeleton профиля).
- `rounded-full` = 999 (Count-бейдж, аватар).

Отступы (→px): p-3=12, p-4=16, p-5=20, p-6=24, gap-2=8, gap-3=12, gap-4=16,
gap-6=24, space-y-2=8, space-y-3=12, space-y-4=16, space-y-6=24, mt-4=16,
ml-1=4, pt-2=8, pl-9=36.

Типографика:
- h1 «Друзья»/имя: `text-3xl font-bold leading-[1.05]`, ls -.02em (h1-h3).
- `.text-mono-label`: Geist Mono, UPPERCASE, letter-spacing .08em (метки секций).
- Stat-label: `text-xs uppercase tracking-wide`.
- match-фраза: `text-sm font-medium text-foreground`.
- bio/подсказки: `text-sm text-muted-foreground`.
- процент в кольце: `text-sm font-semibold tabular-nums`.

Тени/бордеры: карточки/хедер — `border` (border @45%). shadow-float
`0 12px 40px black/.4` — в этой фиче напрямую не используется.

Градиент хедера (getProfileGradient, vibe-colors.ts):
- accent = `oklch(0.88 0.18 130)` (lime).
- **0 вайбов** (фолбэк): один radial-gradient в левом-верхнем углу
  `120% 100% at 0% 0%`, цвет = accent @35% → transparent 60%.
- **1 вайб**: два слоя:
  - `120% 100% at 0% 0%`: цвет вайба[0] @50% → transparent 60%;
  - `80% 80% at 100% 100%` (правый-низ): accent @25% → transparent 60%.
- **2+ вайба** (используется slice(0,3), но в градиент идут только первые 2):
  - `120% 100% at 0% 0%`: вайб[0] @45% → transparent 60%;
  - `80% 80% at 100% 100%`: вайб[1] @30% → transparent 60% (мягче, чем featured).
- VIBE-цвета (OKLCH): calm `0.78 0.10 230`, active `0.74 0.18 35`,
  productive `0.78 0.10 280`, romantic `0.78 0.14 360`, musical `0.78 0.18 320`,
  gaming `0.82 0.16 100`, networking `0.82 0.12 165`.
  (Лейблы: Спокойно/Движ/Продуктивно/Романтично/Музыка/Игры/Нетворкинг.)
- Mobile: radial-gradient → `RadialGradient` с `center`(Alignment.topLeft /
  bottomRight), `radius`, и color-mix → Color с alpha. `color-mix(in oklab, C
  N%, transparent)` ≈ цвет C с opacity N% (поверх transparent).

---

## Состояния

loading:
- friends/loading.tsx: `space-y-6 p-6` → Skeleton инпута `h-10 w-full
  rounded-lg`; ряд из 3 табов `h-9 w-24 rounded-lg gap-2`; 5 скелетонов
  карточек `h-16 w-full rounded-xl`.
- users/[id]/loading.tsx: `space-y-6 p-6` → Skeleton хедера `h-48 w-full
  rounded-2xl`; кнопка `h-10 w-40 rounded-lg`; 2 блока `h-24 w-full rounded-xl`.
- Внутри FriendsList (isPending): 4 скелетона `h-16 rounded-lg`.
- Внутри SearchUsersPanel (isPending): 3 скелетона `h-16 rounded-lg`.
- На users/[id] page (isPending в самом компоненте): один Skeleton
  `h-48 w-full rounded-2xl` (контейнер max-w-3xl p-4).

empty:
- Нет друзей: «У вас пока нет друзей. Найдите кого-нибудь через поиск выше.»
- Нет входящих: «Нет входящих заявок.»
- Нет исходящих: «Нет отправленных заявок.»
- Поиск пусто: «Никого не нашли».
- Поиск <2 символов: «Введите минимум 2 символа.»
- Все empty-тексты: `text-sm text-muted-foreground`.

error:
- users/[id]/error.tsx (route error boundary): main `max-w-2xl items-center
  gap-4 px-4 py-16 text-center` → h1 «Не удалось загрузить профиль»
  (`text-xl font-semibold text-white`), p «Пользователь не найден или у тебя
  нет к нему доступа.» (`text-sm text-muted-foreground`), кнопки: Outline
  «Повторить» (reset) + primary «К друзьям» (Link `/friends`). Также
  `Sentry.captureException(error)` в useEffect.
- В самом page.tsx (isError||!data): «Пользователь не найден» (`text-destructive`).
- Некорректный id: «Некорректный ID пользователя» (`text-destructive`).
- FriendsList isError: «Не удалось загрузить список. Попробуйте обновить страницу.»
- Поиск isError: «Ошибка поиска».
- Мутации: ошибки → `showError(err)` (тост) + rollback оптимистики.

success: рендер списков/профиля/секции вайбов (см. структуру).

---

## Интеракции и анимации
- Тап по UserCard (с href) → переход на `/users/{id}`.
- friendship toggle — **оптимистичный** во ВСЕХ мутациях:
  - send: профиль → pending_outgoing (onMutate); onSuccess дописывает
    friendship_id, инвалидирует outgoing + search; тост «Заявка отправлена»;
    `track("friend_request_sent")`.
  - accept: убирает из incoming + профиль → friends; onSuccess инвалидирует
    friendsList + search; тост «Теперь вы друзья».
  - decline: убирает из incoming + профиль → none; onSuccess инвалидирует search.
  - cancel: убирает из outgoing + профиль → none; onSuccess инвалидирует search.
  - remove: убирает из friendsList + профиль → none; onSuccess инвалидирует
    search; тост «Удалён из друзей». Перед mutate — AlertDialog подтверждения.
  - onError любой мутации → rollback снапшота + showError(err).
- Поиск: debounce 300мс (только при валидном вводе >=2; стирание мгновенно).
- Бесконечный скролл: sentinel `h-4` + IntersectionObserver rootMargin 200px →
  fetchNextPage; пока грузится — Skeleton `h-16 rounded-lg`.
- VibeMatchRing: статический SVG-прогресс (анимации появления нет в web).
- PointsBadge: `animateChange` — только на self-профиле (animatePoints), на
  чужом профиле false.
- Тосты — sonner (web) → app_toast (mobile). Хаптика: web нет → mobile добавить
  лёгкую вибрацию на accept/remove/send (опционально, idiom-mobile).

---

## Данные / API

Эндпоинты (метод + путь, social/urls.py, БЕЗ trailing slash):
- `GET /api/users/{id}` → UserPublicSerializer → UserProfile (с
  friendship_status, friendship_id, friends_count, checkins_count, preferred_vibes).
- `PATCH /api/users/me` → UserMeUpdateSerializer (avatar_asset_id, display_name,
  bio, preferred_vibes, ai_context) → userSchema (auth).
- `GET /api/users/search?q=&offset=` → paginated(UserSearchResult) (LimitOffset).
- `GET /api/friends?offset=` → paginated(FriendListItem — плоский User).
- `GET /api/friends/requests/incoming?offset=` → paginated(IncomingRequest {id, from_user, created_at}).
- `GET /api/friends/requests/outgoing?offset=` → paginated(OutgoingRequest {id, to_user, created_at}).
- `POST /api/friends/requests` body `{to_user_id}` → `{id, status}`.
- `POST /api/friends/requests/{id}/accept` → `{id, status}`.
- `POST /api/friends/requests/{id}/decline` → 204.
- `DELETE /api/friends/requests/{id}` → 204 (cancel outgoing).
- `DELETE /api/friends/{user_id}` → 204 (remove friend).

Маппинг web-хук → Riverpod-провайдер (mobile):
- useUserProfile → userProfileProvider(userId) [TODO: создать], refetchOnMount=always (без staleTime).
- useFriends/useIncoming/useOutgoing → FriendsListController/Incoming/Outgoing (есть).
- useSearchUsers → SearchUsersController (есть; enabled при >=2).
- useUpdateMe → updateMeController/FriendsActions.updateMe [TODO].
- useSend/Accept/Decline/Cancel/Remove → FriendsActions (есть).
- useFriendshipIdLookup → FriendshipIdLookupProvider(userId, status) (есть).

query-keys (web) → Riverpod-семейства (mobile, эквиваленты):
- friends/list/{friends|incoming|outgoing}, friends/search/{q}, user-profile/{id}.

---

## Бизнес-правила и edge-cases
- **self-профиль**: friendship_status==='self' → редирект `/profile`
  (replace). Кнопка дружбы для self не рендерится.
- **Некорректный id**: не число → текст ошибки, без запроса.
- **vibe-match (Jaccard)**: `vibeMatchPercent(a, b)` = round(|a∩b| / |a∪b| *
  100). Если у любого набор пуст → null (UI показывает «Вайбы» вместо 0%).
  Симметрично; 100% при идентичных, 0% при непересекающихся.
- **debounce поиска**: 300мс только при валидном вводе; стирание <2 — мгновенно.
- **дубль-заявки**: friendship_status в поиске нужен, иначе кнопка «Добавить»
  при существующей заявке → бэк 409. friendship_id в поиске НЕ приходит
  (бэк-долг #5) → кнопки cancel/accept для pending в поиске берут id из кеша
  заявок (FriendshipIdLookup); если id нет → кнопка disabled.
- **friendship_id для друзей**: FriendListItem отдаёт плоского юзера без
  Friendship.id → в Friendship.id кладётся user.id (synthetic, только для key;
  remove идёт по user_id).
- **safeParse friendship_status**: неизвестный статус с бэка → fallback 'none'
  + console.warn (на mobile: unknownEnumValue: FriendshipStatus.none — уже есть).
- **avatar_url → avatar_asset_id**: парсинг asset_id из R2-URL при PATCH /me;
  пустая строка → null (сброс).
- **rate-limit**: явной обработки во фронте нет — все ошибки через showError.

---

## Адаптация под мобайл
- URL-search-state (web tabs `defaultValue`, поиск в локальном стейте) → у web
  таб-стейт локальный (не в URL); на mobile — TabController + локальный стейт
  поиска (как уже сделано в friends_screen).
- hover (`hover:bg-accent/30`, `hover:bg-muted`) → pressed/InkWell highlight.
- sonner toast → app_toast (core).
- Dialog/AlertDialog (подтверждение удаления) → `showDialog` (Cupertino/Material).
- Sheet (profile-edit) → полноэкранный/высокий `showModalBottomSheet` или
  fullscreen route; крестика нет, «← Назад к профилю» сверху.
- ImagePicker (purpose=avatar) → mobile media-флоу (см. фича media).
- IntersectionObserver-пагинация → ScrollController + порог 200px.
- SVG vibe-match ring → CustomPainter / CircularProgressIndicator + центр-текст.
- radial-gradient + color-mix → RadialGradient с alpha-цветами (Alignment
  topLeft/bottomRight).
- safe-area: учитывать таб-бар и нижний inset.
- TODO:проверить — есть ли StatusBadge/PointsBadge/VibeBadge/VibeSelector/
  UserAvatar/ImagePicker уже портированными в mobile (нужны для профиля и sheet).
# 06 — Профиль (profile)

Фича профиля: собственный профиль (route), страница «Партнёрам» (B2B, route),
страница «Подписка» (Premium, route). Источник истины — Next.js-проект в
`D:\projects\go\userside\frontend\src`. Лейблы — русские, 1:1 с оригиналом.

Связанные источники (прочитаны полностью):
- `app/(app)/profile/page.tsx`
- `app/(app)/profile/partner/page.tsx`
- `app/(app)/profile/subscription/page.tsx`
- `features/friends/components/profile-header.tsx`
- `features/friends/components/profile-edit-sheet.tsx`
- `features/auth/hooks.ts` (useMe), `features/auth/api.ts` (fetchMe, updatePreferences), `features/auth/schemas.ts` (userSchema)
- `features/auth/logout-button.tsx`
- `features/friends/hooks.ts` (useUpdateMe), `features/friends/schemas.ts` (profileEditSchema)
- `components/brand/points-badge.tsx`, `status-badge.tsx`, `user-avatar.tsx`, `vibe-badge.tsx`
- `features/points/status-schema.ts`
- `features/map/lib/vibe-colors.ts` (getProfileGradient)

---

## Профиль (route)
- Источник: `app/(app)/profile/page.tsx` (+ `features/friends/components/profile-header.tsx`, `features/auth/logout-button.tsx`, `features/checkins/components/my-checkins-list.tsx`)
  Цель: `lib/features/profile/presentation/profile_screen.dart` (+ `widgets/profile_header.dart`)
- Достижимость: гард по авторизации. Web: `useMe()` → если `isUnauthenticated` (нет access-токена ИЛИ запрос `/api/users/me` упал) → `router.replace("/login")`. Промежуточное состояние «токен есть, запрос в полёте» НЕ редиректит (иначе false-positive). Пока `me === undefined` — skeleton. Кнопки навигации: `pointsExtra` → ссылки `/profile/points` (История), `/profile/achievements` (Достижения), `/leaderboard` (Рейтинг); секция кнопок → `/profile/subscription` (Go Premium), `/profile/partner` (Go for Business); кнопка «Редактировать» → открывает `ProfileEditSheet`; `LogoutButton` → logout → `/login`.

### Структура (сверху вниз)
Контейнер `container mx-auto max-w-3xl space-y-6 p-4`:
1. `ProfileHeader` (баннер-градиент): аватар 96, имя + статус-бейдж, bio, статы (друзья/чек-ины/поинты), `pointsExtra` (3 текст-ссылки), `action` (кнопка «Редактировать» + `LogoutButton`).
2. `ProfileEditSheet` (управляемый стейтом `editOpen`, рендерится всегда, открывается по кнопке).
3. Секция CTA `grid gap-3 sm:grid-cols-2`: кнопка «Go Premium» (primary, `shadow-glow-accent`) и «Go for Business» (secondary).
4. Секция «История чек-инов»: `h2` (`text-lg font-semibold`) + `MyCheckinsList`.
Скролл — обычный поток страницы. Pull-refresh — TODO:проверить (в оригинале нет; `MyCheckinsList` подгружает бесконечно). Safe-area и под TabBar — мобильная адаптация (`pb` под нижнюю навигацию).

### Компоненты
- **profile-header** (`profile-header.tsx`): карточка `relative overflow-hidden rounded-2xl border bg-card p-6`, фон — `getProfileGradient(topVibes)` (vibe-радиалки, см. ниже). Внутри `flex flex-col gap-6 sm:flex-row sm:items-start`:
  - `UserAvatar` `h-24 w-24 shrink-0` (96px, `shrink-0`).
  - Колонка `flex-1 space-y-3`: блок имени — `h1 text-3xl font-bold leading-[1.05] md:text-4xl` + `StatusBadge` (в `flex flex-wrap items-center gap-2`); под ним `bio` (`mt-1 text-muted-foreground`), только если непустой.
  - Статы `flex flex-wrap items-center gap-4 text-sm`: `Stat("Друзей", friends)`, `Stat("Чек-инов", checkins)`, затем `flex items-center gap-2` с `PointsBadge` + `pointsExtra`.
  - `Stat`: `div text-lg font-semibold` (value) над `div text-xs uppercase tracking-wide text-muted-foreground` (label).
  - `pt-2` → слот `action`.
  - `effectiveStatus = status ?? deriveStatusFromPoints(points)`.
  - `animatePoints` включён только на self (поинты могут вырасти в сессии).
- **points-badge** (`points-badge.tsx`): `inline-flex items-center gap-1.5 rounded-full font-semibold`. md: `h-7 px-3 text-sm [&_svg]:size-3.5`; sm: `h-6 px-2 text-xs [&_svg]:size-3`. variant `soft` (default): `bg-primary/15 text-primary`; `gradient`: `bg-primary text-primary-foreground shadow-glow-accent-center`. Иконка `Sparkles strokeWidth=2.5`. Текст — `formatPoints` (K-сокращение). `animateChange` → pulse scale 1→1.18→1 за 600ms на рост.
- **status-badge** (`status-badge.tsx`): `inline-flex items-center gap-1.5 rounded-full font-semibold`, размеры как points-badge. Иконка `strokeWidth=2.5` + подпись `status.name` (если не `iconOnly`). `aria-label="Статус: <name>"`, `title=<name>`. Визуалы по `status.code`:
  - **guest** — иконка `Footprints`; `bg-muted/40 text-muted-foreground ring-1 ring-inset ring-border`.
  - **explorer** — `Compass`; **cyan** `--color-status-explorer` (#1AD1D1): bg = color-mix 18%, fg = цвет, inset ring 1px @30%.
  - **navigator** — `MapPinned`; `bg-primary/15 text-primary ring-1 ring-inset ring-primary/30` (lime).
  - **insider** — `Sparkle`; **amber-gold** `--color-status-insider` (#FFA86D): bg = color-mix 20%, fg = цвет, inset ring 1px @30%.
  - **legend** — `Crown`; `bg-primary text-primary-foreground shadow-glow-accent` (solid lime + glow).
- **user-avatar** (`user-avatar.tsx`): `relative inline-flex shrink-0 items-center justify-center overflow-hidden rounded-full bg-secondary font-semibold text-foreground ring-1 ring-inset ring-border`. Размеры: sm 32 / md 40 / lg 48 / xl 64 (в хедере — внешний `className h-24 w-24` = 96). `active` → `ring-2 ring-primary ring-offset-2 ring-offset-background`. Есть `src` → `<Image>` (`object-cover size-full`), иначе инициалы (`getInitials`: 1 слово → 2 первые буквы upper; 2+ слов → первая буква первого + первая последнего; пусто → `?`).
- **vibe-badge** (`vibe-badge.tsx`): на странице профиля напрямую не используется (используется в `ProfileEditSheet` через `VibeSelector`). `inline-flex items-center gap-1.5 rounded-full font-medium`, размеры sm `h-6 px-2 text-xs`/md `h-7 px-3 text-xs`/lg `h-8 px-3.5 text-sm`. Варианты: `soft` (bg color-mix 20% + fg цвет), `solid` (bg цвет + `text-white`), `outline` (transparent + inset ring 1px + fg цвет). Иконки `VIBE_ICONS` (Lucide), лейбл — `VIBE_COLORS[vibe].label`. Цвета вайбов из `VIBE_COLORS` (см. ниже).
- **меню-строки**: явных «меню-строк» в оригинале нет — навигация реализована двумя CTA-кнопками (Go Premium / Go for Business) и тремя текст-ссылками `pointsExtra` (История · Достижения · Рейтинг).

### Визуальные токены
- Цвета (CSS → AppColors): `bg-card`/`--card` #1D1F26 → `AppColors.card`; `bg-secondary` #2B2E36 → `AppColors.secondary`; `text-muted-foreground` #A1A4AC → `AppColors.mutedForeground`; `--text-mute` #666970 → `AppColors.textMute`; `bg-primary` #B0EE65 → `AppColors.primary`; `text-primary-foreground` #0C1503 → `AppColors.primaryForeground`; `border` #45474E@45% → `AppColors.border`; `bg-muted` #1D1F26 → `AppColors.muted`; status-explorer #1AD1D1 → `AppColors.statusExplorer`; status-insider #FFA86D → `AppColors.statusInsider`; `text-destructive` #F4514F → `AppColors.destructive`.
- Радиусы: `rounded-2xl` = 32 (`AppRadius.xl2`) — карточка хедера и skeleton; `rounded-lg` = 16 (`AppRadius.lg`) — CTA-кнопки; `rounded-full` = 999 (`AppRadius.full`) — бейджи/аватар.
- Отступы: `p-4` = 16; `p-6` = 24; `space-y-6` = 24; `space-y-4` = 16; `space-y-3` = 12; `gap-6` = 24; `gap-4` = 16; `gap-3` = 12; `gap-2` = 8; `gap-1.5` = 6; `gap-1` = 4; `pt-2` = 8; `mt-1` = 4; `py-4` = 16.
- Типографика: `h1 text-3xl` (30) `font-bold leading-[1.05]` (md → text-4xl, на мобайле остаётся 30); Stat value `text-lg` (18) `font-semibold`; Stat label `text-xs` (12) `uppercase tracking-wide`; bio — base + `text-muted-foreground`; ссылки `text-xs` (12) `text-primary`; CTA title `text-sm` (14) `font-semibold`; CTA subtitle `text-xs` (12). Шрифт Geist; h1 letter-spacing -.02em.
- Тени: CTA «Go Premium» и legend-бейдж — `shadow-glow-accent` (0 0 40px primary/.45-аналог); `points-badge gradient` — `shadow-glow-accent-center` (0 0 40px primary/.45). В мобайле glow реализован `BoxShadow(color: primary@0.45, blurRadius: 24)`.
- Бордеры: `border` (1px @45% border) на карточке хедера, secondary-CTA, аватаре (ring-inset), бейджах explorer/insider/navigator/guest.
- Градиент хедера — см. блок «getProfileGradient» ниже.
- Glow: на CTA Premium и points gradient.

### Состояния
- **loading**: пока `me === undefined` (токен есть, запрос в полёте) — `Skeleton h-48 w-full rounded-2xl` в контейнере `max-w-3xl p-4`. Mobile: `_ProfileSkeleton` — Container 192×∞ `surfaceHi` rounded-2xl.
- **empty**: явного empty нет; статы по умолчанию 0, bio скрывается если пустой, поинты → 0 → status guest.
- **error**: запрос `/me` упал → `isUnauthenticated` → редирект на `/login` (не тост). Ошибки `useUpdateMe` → `showError` (sonner-тост) → в мобайле app_toast.
- **success**: данные `me` отрисованы.

### Интеракции и анимации
- Тап «Редактировать» (`Pencil` size-4) → открыть `ProfileEditSheet` (`setEditOpen(true)`). В мобайле — bottom/полноэкранный sheet (`showProfileEditSheet`).
- `pointsExtra`-ссылки → навигация `/profile/points`, `/profile/achievements`, `/leaderboard`. **В мобайле сейчас → `showSuccessToast(context, 'Скоро')`** (заглушка, экраны не портированы).
- CTA «Go Premium» → `/profile/subscription`; «Go for Business» → `/profile/partner`. **В мобайле сейчас → `showSuccessToast(context, 'Скоро')`** (страницы не портированы).
- `LogoutButton` → `logout()` (POST `/api/auth/clear`), затем `clearAuth()`, `queryClient.clear()`, `resetAnalytics()`, `router.replace("/login")`. Лейбл «Выйти» / во время «Выходим...», disabled. **Подтверждения logout в оригинале НЕТ** — клик сразу выходит. Мобайл: `authController.logout()`.
- `PointsBadge` pulse-анимация при росте поинтов (600ms scale).
- Хаптика — TODO:проверить (в вебе отсутствует; для мобайла рекомендуется лёгкая на logout/save).

### Данные / API
- **GET `/api/users/me`** → `userSchema` (поля: `id, email, first_name, last_name, display_name, avatar_url, bio, points, is_email_verified, is_onboarded, friends_count, checkins_count, status?, preferred_vibes[], ai_context`). Web: `useMe()` (react-query, ключ `["me"]`, `enabled: Boolean(accessToken)`, `staleTime: 5min`, `retry: false`). Мобайл: данные из `authControllerProvider` (`AuthAuthenticated.user`) — НЕ отдельный useMe-провайдер.
- **PATCH `/api/users/me`** (через `updateMe` в `features/friends/api.ts`, хук `useUpdateMe`) — обновляет `display_name, bio`; `avatar_url` НЕ принимается на PATCH (отдельный media-флоу). `preferred_vibes, ai_context` → **PUT `/api/users/me/preferences`** (см. `updatePreferences` в `auth/api.ts`). TODO:проверить точное распределение полей между двумя эндпоинтами в `friends/api.ts::updateMe` (файл не читался — он только импортируется).
- **GET `/api/checkins/...`** (через `MyCheckinsList`) — история чек-инов (отдельная фича).
- Riverpod-маппинг: `useMe` → `authControllerProvider` (есть); `useUpdateMe` → провайдер обновления профиля внутри profile-фичи (`profile_repository.dart`). История поинтов/достижений/рейтинг — провайдеров нет (не портированы).

### Бизнес-правила и edge-cases
- **Статус-пороги** (из `status-schema.ts`, должны совпадать с `apps/gamification/services/status.py`):
  - guest — threshold **0** — «Гость города»
  - explorer — threshold **100** — «Исследователь»
  - navigator — threshold **500** — «Навигатор города»
  - insider — threshold **2000** — «Инсайдер»
  - legend — threshold **10000** — «Легенда города»
  `deriveStatusFromPoints(points)` идёт по убыванию и возвращает первый, у которого `points >= threshold`; fallback — guest. `getNextStatus(code)` → следующий уровень для UI «до следующего N» (на этом экране не используется). Если бэк прислал `status` — используем его, иначе деривация из поинтов.
- **Формат поинтов** (`formatPoints`): `n >= 1000` → `(n/1000).toFixed(1)` с обрезкой `.0` + `K` (1500 → «1.5K», 2000 → «2K»); иначе число как есть.
- **self**: `animatePoints=true` только на собственном профиле. Bio рендерится только если непустой. avatar_url нормализуется: null/'' → инициалы.
- `getInitials`: пустое имя → `?`.

### Адаптация под мобайл
- Sheet вместо dialog/side-sheet: web `ProfileEditSheet` — side-sheet (полноэкранный <sm) → мобайл bottom/fullscreen modal `showProfileEditSheet`.
- hover → pressed (`InkWell`/`Material` ripple вместо `hover:underline`/`hover:bg`).
- `sonner` toast → `app_toast` (`showSuccessToast`/`showErrorToast`).
- Layout `flex-col sm:flex-row` хедера → на мобайле всегда колонка (аватар сверху, контент снизу).
- `container max-w-3xl` → полная ширина с `p-4` (16) и нижним паддингом под TabBar (мобайл: `EdgeInsets.fromLTRB(16,16,16,120)`).
- `grid sm:grid-cols-2` CTA → на мобайле один столбец (стэк с `gap-3`).

---

## Партнёрам (route)
- Источник: `app/(app)/profile/partner/page.tsx`
  Цель: `lib/features/profile/presentation/partner_screen.dart` (НЕ СОЗДАН)
- Достижимость: ссылка-кнопка «Go for Business» с экрана профиля → `/profile/partner`. Назад — ссылка «← Назад в профиль» → `/profile`. Гард авторизации наследуется от layout `(app)`.

### Структура (сверху вниз)
Контейнер `container mx-auto max-w-2xl space-y-8 p-4 pb-28`:
1. Ссылка «← Назад в профиль» (`ArrowLeft size-4`, `text-sm text-muted-foreground`).
2. `header space-y-2`: моно-лейбл `Store size-3.5 text-primary` + «для партнёров · b2b»; `h1 text-3xl font-bold leading-[1.05] md:text-4xl` «Go for Business»; параграф-заглушка `text-sm text-muted-foreground`.
3. Секция «Преимущества» `grid gap-3 sm:grid-cols-2` — 4 карточки PERKS (`rounded-xl border bg-card p-4`): иконка в круге `size-9 rounded-full bg-secondary` (`Icon size-4 text-primary`), `h3 mt-3 font-semibold`, текст `mt-1 text-sm text-muted-foreground`.
4. Секция «Тарифы»: моно-лейбл «тарифы»; `grid gap-4 sm:grid-cols-2` — 2 плана PLANS (`PlanBody`).
5. Сноска `text-center text-xs text-[--text-mute]` «Заглушка...».

### Компоненты
- **PERKS** (4): «Верификация места» (`MapPin`), «Аналитика вайбов» (`BarChart3`), «Промо и афиша» (`Megaphone`), «Поддержка» (`Headphones`). Тексты — заглушки (см. источник, дословно).
- **PLANS** (2):
  - «Старт» — «19 900 ₸ / мес» — [«1 заведение», «Базовая аналитика», «До 3 промо в месяц»] — карточка `rounded-2xl border bg-card p-5`.
  - «Бизнес» — «49 900 ₸ / мес» — [«До 5 заведений», «Полная аналитика вайбов», «Безлимит промо», «Менеджер»] — `featured`, карточка `rounded-2xl p-5` с двойной радиалкой (см. токены).
- **PlanBody**: заголовок `flex justify-between` (`font-semibold` name + если featured моно-лейбл «популярный» `text-primary`); цена `mt-1 text-xl font-bold`; список фич `mt-4 space-y-2` (`Check mt-0.5 size-4 text-primary strokeWidth=2.5` + текст `text-sm`); кнопка `mt-5 w-full` «Оставить заявку» (featured → `default + shadow-glow-accent`, иначе `secondary`).

### Визуальные токены
- Радиусы: `rounded-xl` = 24 (перк-карточки), `rounded-2xl` = 32 (планы), `rounded-full` = 999 (круг иконки).
- Отступы: `space-y-8` = 32; `pb-28` = 112; `p-4` = 16; `p-5` = 20; `gap-4` = 16; `gap-3` = 12; `size-9` = 36; `mt-3` = 12; `mt-4` = 16; `mt-5` = 20.
- Типографика: моно-лейбл `.text-mono-label` — Geist Mono, UPPERCASE, letter-spacing .08em; h1 30/(md 36) -.02em; цена `text-xl` (20) bold.
- Градиент featured-плана (B2B, бирюзово-лаймовый): `radial-gradient(120% 100% at 0% 0%, oklch(0.82 0.12 165 / 0.22), transparent 60%)` (networking-бирюза) + `radial-gradient(80% 80% at 100% 100%, oklch(0.88 0.18 130 / 0.18), transparent 60%)` (lime) поверх `var(--surface)` (#1D1F26).
- Цвета: `bg-card`, `bg-secondary`, `text-primary` (lime для иконок/чеков), `text-muted-foreground`, `--text-mute`.

### Состояния
- Статическая страница-заглушка. Нет loading/empty/error. «success» — отрисованный контент.

### Интеракции и анимации
- «← Назад в профиль» → `/profile`.
- Кнопка «Оставить заявку» (любой план) → `handleContact()` → `toast.info("Спасибо за интерес", { description: "Форма для партнёров скоро появится. Заглушка для демо." })`. В мобайле → `app_toast`.
- Анимаций нет.

### Данные / API
- Нет API. Все данные — статические константы (`PERKS`, `PLANS`). Riverpod не нужен.

### Бизнес-правила и edge-cases
- Полностью демо/заглушка: цены и условия декоративные. `featured`-флаг управляет стилем (градиент + «популярный» + glow-кнопка).

### Адаптация под мобайл
- `toast.info` (sonner) → `app_toast` (info-вариант). TODO:проверить наличие info-варианта в app_toast.dart.
- `grid sm:grid-cols-2` → один столбец на мобайле.
- hover на ссылке «Назад» → pressed.
- `max-w-2xl` → полная ширина, `pb-28` под TabBar.

---

## Подписка (route)
- Источник: `app/(app)/profile/subscription/page.tsx`
  Цель: `lib/features/profile/presentation/subscription_screen.dart` (НЕ СОЗДАН)
- Достижимость: кнопка «Go Premium» с профиля → `/profile/subscription`. Назад — «← Назад в профиль». Гард авторизации от layout `(app)`.

### Структура (сверху вниз)
Контейнер `container mx-auto max-w-2xl space-y-8 p-4 pb-28`:
1. Ссылка «← Назад в профиль» (`ArrowLeft size-4`).
2. `header space-y-2`: моно-лейбл `Sparkles size-3.5 text-primary` + «для пользователей»; `h1 text-3xl font-bold` «Go Premium»; параграф-заглушка `text-sm text-muted-foreground`.
3. **Premium-карточка** (featured) `rounded-2xl p-6` с лайм-радиалкой: блок цены (моно-лейбл `Crown` + «premium» `text-primary`; `990 ₸` `text-3xl font-bold` + «/ мес» моно-лейбл); список `PREMIUM_FEATURES` `mt-5 space-y-2.5` (`Check size-4 text-primary strokeWidth=2.5`); кнопка `mt-6 w-full size-lg shadow-glow-accent` «Оформить Premium».
4. **Free-карточка** `rounded-2xl border bg-card p-6`: заголовок `flex justify-between` (моно-лейбл «free · текущий план» + «0 ₸» `text-sm font-semibold text-muted-foreground`); список `FREE_FEATURES` `mt-4 space-y-2.5` (приглушённый, `Check size-4` без primary, `text-muted-foreground`).
5. Сноска `text-center text-xs text-[--text-mute]` «Заглушка. Отмена в любой момент...».

### Компоненты
- **PREMIUM_FEATURES** (5): «Безлимитные AI-рекомендации мест и людей», «Расширенные фильтры по вайбам и времени», «Приоритет в Connect — тебя видят раньше», «Ранний доступ к закрытым ивентам», «Бейдж Premium в профиле».
- **FREE_FEATURES** (3): «Карта вайбов и чек-ины», «Базовые AI-рекомендации», «До 10 друзей в Connect».
- Чеки: premium — `text-primary strokeWidth=2.5`; free — без цвета (наследует muted), `strokeWidth=2`.

### Визуальные токены
- Радиусы: `rounded-2xl` = 32 (обе карточки).
- Отступы: `space-y-8` = 32; `p-6` = 24; `pb-28` = 112; `mt-5` = 20; `mt-6` = 24; `mt-4` = 16; `space-y-2.5` = 10; `gap-2.5` = 10; `gap-1.5` = 6.
- Типографика: моно-лейбл (Mono UPPERCASE ls .08em); цена `text-3xl` (30) bold; h1 30/(md 36) -.02em; фичи `text-sm` (14).
- Градиент Premium-карточки (лайм-маджента): `radial-gradient(120% 100% at 0% 0%, oklch(0.88 0.18 130 / 0.22), transparent 60%)` (lime) + `radial-gradient(80% 80% at 100% 100%, oklch(0.78 0.18 320 / 0.16), transparent 60%)` (musical-маджента) поверх `var(--surface)` (#1D1F26).
- Glow: кнопка «Оформить Premium» — `shadow-glow-accent`.
- Цвета: `text-primary` (lime, чеки/лейбл premium), `bg-card`+`border` (free-карта), `text-muted-foreground` (free-фичи и цена), `--text-mute` (сноска).

### Состояния
- Статическая страница-заглушка. Нет loading/empty/error.

### Интеракции и анимации
- «← Назад в профиль» → `/profile`.
- «Оформить Premium» → `handleSubscribe()` → `toast.info("Оплата скоро будет доступна", { description: "Подключаем платёжный провайдер. Заглушка для демо." })`. Мобайл → `app_toast`.
- Анимаций нет.

### Данные / API
- Нет API. Статические константы. Riverpod не нужен. (Реальная подписка — будущий платёжный провайдер, заглушка.)

### Бизнес-правила и edge-cases
- Демо/заглушка. Free помечен как «текущий план» (хардкод — нет проверки реального плана юзера). Premium-бейдж в профиле упомянут в фичах, но в UI профиля пока не реализован.

### Адаптация под мобайл
- `toast.info` → `app_toast` (info).
- `max-w-2xl` → полная ширина, `pb-28` под TabBar.
- hover → pressed.

---

## getProfileGradient — логика 0/1/2 вайбов
Источник: `features/map/lib/vibe-colors.ts`. accent (lime) = `oklch(0.88 0.18 130)`.
- **0 вайбов**: один lime-blob из левого-верхнего угла — `radial-gradient(120% 100% at 0% 0%, color-mix(accent 35%, transparent), transparent 60%)`.
- **1 вайб**: vibe-blob из левого-верхнего (50%) + lime-blob из правого-нижнего (25%):
  `radial-gradient(120% 100% at 0% 0%, color-mix(vibeA 50%, transparent), transparent 60%)` + `radial-gradient(80% 80% at 100% 100%, color-mix(accent 25%, transparent), transparent 60%)`.
- **2+ вайба**: vibeA из левого-верхнего (45%) + vibeB из правого-нижнего (30%) (мягче featured):
  `radial-gradient(120% 100% at 0% 0%, color-mix(vibeA 45%, transparent), transparent 60%)` + `radial-gradient(80% 80% at 100% 100%, color-mix(vibeB 30%, transparent), transparent 60%)`.
Хедер передаёт `topVibes = preferred_vibes.slice(0,3)` (мобайл: `.take(3)`). Реализация в `profile_header.dart::_gradientLayers` повторяет эту логику стопками RadialGradient (топ-лево radius 1.2, низ-право radius 0.9, stops [0, 0.6]).

### VIBE enum (VIBE_COLORS, OKLCH значения и лейблы)
- calm — `oklch(0.78 0.10 230)` — «Спокойно» (≈ #6EC3EB cyan)
- active — `oklch(0.74 0.18 35)` — «Движ» (≈ #FF7957 orange)
- productive — `oklch(0.78 0.10 280)` — «Продуктивно» (≈ #AAB1F7)
- romantic — `oklch(0.78 0.14 360)` — «Романтично» (≈ #FF8FB4)
- musical — `oklch(0.78 0.18 320)` — «Музыка» (≈ #E98DFE)
- gaming — `oklch(0.82 0.16 100)` — «Игры» (≈ #DDC52B, hue сдвинут на 100 чтобы не сливался с lime)
- networking — `oklch(0.82 0.12 165)` — «Нетворкинг» (≈ #70DDB1)
Иконки (`vibe-badge.tsx`): calm `Coffee`, active `Flame`, productive `Briefcase`, romantic `Heart`, musical `Music`, gaming `Gamepad2`, networking `Users`.

---

## Статус порта (mobile)
| компонент/экран | mobile-файл | статус |
|---|---|---|
| Профиль (own) | `lib/features/profile/presentation/profile_screen.dart` | [x] портирован |
| profile-header | `lib/features/profile/presentation/widgets/profile_header.dart` | [x] |
| profile-edit-sheet | `lib/features/profile/presentation/widgets/profile_edit_sheet.dart` | [x] (не читался в этом проходе — TODO:проверить соответствие) |
| points-badge | `lib/core/widgets/brand/points_badge.dart` | [x] |
| status-badge | `lib/core/widgets/brand/status_badge.dart` | [x] |
| user-avatar | `lib/core/widgets/brand/user_avatar.dart` | [x] (не читался — TODO:проверить) |
| vibe-badge | — | [ ] нет файла (есть только `vibe_selector.dart`) |
| status-schema | `lib/features/points/status_helpers.dart` | [x] |
| Партнёрам (route) | — | [ ] НЕ портирован (CTA → toast «Скоро») |
| Подписка (route) | — | [ ] НЕ портирован (CTA → toast «Скоро») |
| История/Достижения/Рейтинг (pointsExtra) | — | [ ] НЕ портированы (ссылки → toast «Скоро») |
# 07 — Чек-ины (создание, мои чек-ины, медиа-пайплайн)

Порт фичи `checkins` (создание чек-ина) + `media` (загрузка фото) из Next.js во Flutter 1:1.
Лента `/feed` описана в другом спеке — здесь только **диалог создания**, **мои чек-ины**, **медиа-пайплайн** и **визуальный спек checkin-card**.

ИСТОЧНИКИ (frontend, read-only):
- `features/checkins/components/{checkin-dialog,my-checkins-list,checkin-card,checkins-infinite-list}.tsx`
- `features/checkins/hooks/{use-create-checkin,use-my-checkins,use-like-checkin}.ts`
- `features/checkins/{api,schemas,cursor,query-keys}.ts`
- `features/media/{index,image-picker,use-image-upload,compress,r2-upload,schemas,api,query-keys}.ts`, `R2_CORS.md`
- `features/map/lib/distance.ts` (CHECKIN_RADIUS_METERS), `features/map/hooks/use-user-location.ts`, `features/map/components/place-sheet.tsx`

ПОРТИРОВАНО В MOBILE (статус):
- `lib/features/checkins/data/checkin_models.dart` — модели CheckIn/CheckinPlace/CheckinAuthor/CheckinsPage. **Готово.** Но: НЕТ модели create-input (`CreateCheckinInput`/payload) и НЕТ `points_delta`/`unlocked_achievements` в `CheckIn` (веб их парсит optional).
- `lib/features/checkins/data/checkins_repository.dart` — feed/me/like/unlike + `extractCursor`. **Готово.** Но: НЕТ `createCheckin` (POST /api/checkins/).
- `lib/features/checkins/application/my_checkins_controller.dart` — курсорная пагинация + оптимистичный лайк. **Готово.**
- `lib/features/checkins/presentation/{checkin_card,my_checkins_list,relative_time}.dart` — **Готово.**
- **НЕ ПОРТИРОВАНО:** диалог создания чек-ина (`checkin-dialog.tsx`), вся фича `media` (image-picker, use-image-upload, compress, r2-upload, presign/confirm/status API), гео-гейт, точка входа из place-sheet (в `map_screen.dart` нет ни place-sheet, ни кнопки чек-ина).

---

## Чек-ин (создание) (sheet)
- Источник: `features/checkins/components/checkin-dialog.tsx`   Цель: `lib/features/checkins/presentation/checkin_create_sheet.dart` (новый) + `lib/features/checkins/application/create_checkin_controller.dart` (новый)
- Достижимость: открывается из **place-sheet** (карточка места на карте) кнопкой «Чек-ин». В вебе (`place-sheet.tsx`): кнопка `w-full`, лейбл `Чек-ин` если в радиусе, иначе `Подойдите ближе для чек-ина`, `disabled` когда `distance > 100`, `title="Подойдите ближе (≤ 100 м)"`. На мобайле place-sheet ещё не портирован (`map_screen.dart` без него) — TODO:проверить точку входа после порта place-sheet.
- Гео-гейт: при открытии диалога вызывается `request()` геолокации в **strict-режиме** (`useUserLocation({ strict: true, auto: false })`) — без fallback на центр Астаны; denied/error → coords = null.

### Структура (сверху вниз)
В вебе это `Dialog` (центрированный, `sm:max-w-md`, `z-[60]`). На мобайле → **bottom sheet** (модальный, scrollable, safe-area, отступ под клавиатуру).
- **header**: `DialogTitle` = `Чек-ин в {place.name}`; `DialogDescription` = `Добавьте фото и комментарий — необязательно.`
- **форма** (`flex flex-col gap-4` = вертикальный gap 16):
  1. блок «Фото» (`gap-2` = 8): `Label` «Фото» + `ImagePicker` (purpose=checkin, allow_camera, enable_compression, label="Добавить фото").
  2. блок «Комментарий» (`gap-2` = 8): `Label htmlFor=comment` «Комментарий» + `Textarea` (`maxLength=500`, `rows=3`, placeholder `Как тут?`).
  3. `GpsHint` — строка статуса гео (см. Состояния).
  4. при `photoBusy` — подсказка `Дождитесь окончания обработки фото перед чек-ином.` (`text-muted-foreground text-xs`).
- **footer** (`DialogFooter`): кнопка `Отмена` (variant ghost) + кнопка submit `Чек-ин` / `Отправка...`.
- Хэндл/крестик: в вебе Dialog рисует свой close-крестик; на мобайле sheet → хэндл сверху + закрытие свайпом/тапом по фону.

### Компоненты
- **vibe-selection (чипы): ОТСУТСТВУЕТ.** В исходном `checkin-dialog.tsx` выбора вайба НЕТ — вайб берётся от места, не от чек-ина. Форма содержит только фото + комментарий. (Спек-шаблон упоминает vibe-selection как возможный компонент, но в коде его нет — НЕ добавлять.)
- **image-picker** (`features/media/image-picker.tsx`) — см. раздел «Image-picker» ниже.
- **text-area**: `Textarea`, maxLength 500, 3 строки, placeholder `Как тут?`. Цвета из app_colors (см. токены).
- **submit-кнопка**: disabled по агрегату условий (см. Бизнес-правила), лейбл `Отправка...` пока `isPending`, иначе `Чек-ин`.
- **checkin-card** — визуальный спек ниже (уже портирован).
- **geo-gate** (`GpsHint`) — строка статуса под формой.

### Image-picker (компонент)
Источник: `features/media/image-picker.tsx`. Цель: `lib/features/media/presentation/image_picker.dart` (новый).
- Веб: дроп-зона (`border-2 border-dashed rounded-lg p-6`, center) + скрытые `<input type=file>`. На мобайле drag&drop неактуален → тап открывает выбор источника (галерея/камера).
- Состояние пусто: иконка `Upload` (size-8, text-muted), текст `Перетащи файл или нажми для выбора` (на мобайле адаптировать → `Нажмите чтобы выбрать фото`), подпись `JEG, PNG, WebP · до 10 МБ` (точный текст в коде: `JPEG, PNG, WebP · до 10 МБ`).
- Превью: `<img>` `max-h-48 max-w-full object-cover rounded-md` (для аватаров `rounded-full h-32 w-32`, но чек-ин — `rounded=false`). Кнопка удаления — крестик `X` (size-4) в правом-верхнем углу превью (`-right-2 -top-2`, `rounded-full bg-background p-1 shadow`), `aria-label="Удалить"`, скрыта пока `is_busy`.
- Оверлей загрузки (`is_busy`): `absolute inset-0`, `bg-background/70 backdrop-blur-sm`, спиннер `Loader2` (size-6, animate-spin) + лейбл фазы + прогресс-бар.
- `allow_camera` (true для чек-ина): дополнительная кнопка `Сделать фото` (variant outline, size sm, `w-full sm:hidden` — только мобайл), второй input с `capture="environment"`.
- Лейблы фаз (`phaseLabel`): compressing=`Сжимаем...`, presigning=`Готовим загрузку...`, uploading=`Загружаем...`, confirming=`Подтверждаем...`, processing=`Обрабатываем...`.
- Прогресс-бар показывается ТОЛЬКО на фазе `uploading`: `h-1 w-32 rounded-full bg-muted`, заполнение `bg-primary`, ширина `${Math.round(progress*100)}%`.
- При успехе тост `Фото загружено`. При `error` — тост с текстом ошибки.
- `onChange(public_url, key)` пробрасывает наружу URL и R2-ключ; при удалении — `("", null)`.
- `on_phase_change(phase)` пробрасывает фазу наружу (форма блокирует сабмит).
- accept: `image/jpeg,image/png,image/webp` (HEIC/HEIF допускаются валидатором, но в `accept` не указаны — TODO:проверить нужно ли добавить heic в мобильный picker, iOS отдаёт HEIC).

### Визуальные токены
Перевод CSS-переменных `globals.css .dark` → `app_colors.dart` (уже есть в `lib/core/theme/app_colors.dart`):
- фон sheet/dialog: `--popover #16181F` → `AppColors.popover` (Dialog использует popover-фон); карточка/инпут-фон `--card/--muted #1D1F26` → `AppColors.card`/`AppColors.surface`.
- surface-hi/`--secondary` #2B2E36 → `AppColors.surfaceHi`.
- текст: foreground `#F4F5F9` → `AppColors.foreground`; muted-foreground `#A1A4AC` → `AppColors.mutedForeground` (=textDim); text-mute `#666970` → `AppColors.textMute`.
- primary/accent/lime `#B0EE65` → `AppColors.primary`; primary-foreground `#0C1503` (текст на primary-кнопке).
- destructive `#F4514F` → `AppColors.destructive` (ошибки гео/«слишком далеко»).
- emerald-500 (`text-emerald-500`) для «в радиусе» — TODO:проверить, в app_colors нет emerald; добавить токен или взять primary/успех-цвет.
- rose-500 `#F43F5E` → `AppColors.rose` (заливка сердца лайка).
- border `#45474E@45%` → `AppColors.border`.
- glass/blur (не в этом диалоге, но в оверлее image-picker): `bg-background/70 backdrop-blur-sm` → полупрозрачный background + BackdropFilter blur. shadow-float `0 12px 40px black/.4`.
- РАДИУСЫ: rounded-lg=16 (image-picker дроп-зона, оверлей), rounded-md (превью ≈12), rounded-xl=24 (фото в карточке), rounded-2xl=32 (карточка), rounded-full=999 (крестик удаления, прогресс-бар, аватар). sm=8, md=12.
- ОТСТУПЫ: gap-4=16 (форма), gap-2=8 (блок label+input), gap-3=12 (карточка), p-4=16 (карточка/dialog padding), p-6=24 (дроп-зона). size-12=48, size-8=32, size-6=24, size-4=16.
- ТИПОГРАФИКА: Geist; text-sm=14, text-xs=12. Label — `text-sm font-medium`. mono-лейбл (`text-mono-label` в place-sheet для distanceLabel) = Geist Mono + UPPERCASE + letter-spacing .08em.

### Состояния
- **loading (отправка)**: кнопка submit → `Отправка...`, disabled; `createCheckinMut.isPending`.
- **loading (фото)**: image-picker показывает оверлей + фаза + прогресс (на `uploading`); сабмит заблокирован пока фаза busy.
- **gps requesting**: `GpsHint` → `Определяем геопозицию...` (`text-muted-foreground text-sm`).
- **gps denied**: `Доступ к геолокации запрещён` (destructive) + кнопка-ссылка `Повторить`.
- **gps error**: `Не удалось получить координаты` (destructive) + `Повторить`.
- **gps granted + дистанция**: в радиусе → `В радиусе чек-ина (N м)` (emerald-500); далеко → `Слишком далеко: N м (нужно ≤100)` (destructive). N = `Math.round(distance)`.
- **empty**: форма всегда доступна (фото/коммент необязательны).
- **error (тосты sonner → app_toast)**:
  - нет coords при сабмите: `Не удалось определить вашу геопозицию`.
  - дистанция > 100: `Подойдите ближе к месту (≤100м)`.
  - фото в обработке: `Дождитесь окончания обработки фото`.
  - API `photo_not_ready`: `Фото ещё обрабатывается на сервере. Подождите пару секунд и попробуйте снова.`.
  - API `photo_not_found` (после исчерпания ретрая): `Фото потеряно на сервере. Загрузите его ещё раз.` (сбрасывает photoUrl/photoKey/phase).
  - прочие: текст из `getApiErrorMessage(err)`.
- **success**: закрытие диалога (`handleOpenChange(false)`) + `onSuccess?.()`. Тосты поинтов/достижений — в `use-create-checkin` (см. Данные/API → поинты).

### Интеракции и анимации
- **Открытие**: при `open=true` → `request()` геолокации (strict). На мобайле — открыть bottom sheet + запросить permission гео.
- **Закрытие**: `handleOpenChange(false)` сбрасывает форму: `comment=""`, `photoUrl=""`, `photoKey=null`, `photoPhase="idle"`.
- **Пайплайн фото (выбор → готово)** — точный порядок фаз (`use-image-upload.ts`):
  1. `compressing` — `compressImage(file)` (см. compress.ts). Best-effort: при ошибке грузим оригинал.
  2. `presigning` — `requestPresign({purpose, content_type, content_length})` → `{asset_id, upload_url, key, expires_in}`.
  3. `uploading` — `uploadToR2({upload_url, file, content_type, on_progress})` — PUT в R2 по presigned URL, прогресс 0..1.
  4. `confirming` — `confirmUpload(asset_id)` (POST {asset_id}; НЕ key). Бэк делает HEAD на R2.
  5. Если `confirmed.status === 'ready'` → фаза `ready`, `on_success`. Если `failed` → `error`. Если `pending` → фаза `processing` (поллинг).
  6. `processing` (поллинг) — `GET /api/media/{asset_id}` каждые `polling_interval_ms` (1500мс) пока не `ready`/`failed`, таймаут `polling_timeout_sec` (60с) → `error` (`Обработка фото заняла слишком много времени. Попробуйте ещё раз.`).
  - `key` (R2 original key) запоминается с presign-шага и используется как `photo_key` чек-ина.
- **submit**: validation гео → busy-чек → `createCheckinMut.mutate({place_id, lat, lng, photo_key, comment})`.
- **photo_not_found retry**: один тихий ретрай через **800мс** (race между Celery-PROCESSED и primary-БД, с которой читает /checkins/). Флаг `retrying` гарантирует один ретрай; второй фейл → сброс фото + тост.
- **тосты**: sonner → `app_toast` (`lib/core/widgets/app_toast.dart`).
- **хаптика**: в вебе нет; на мобайле добавить лёгкую хаптику на успешный чек-ин/лайк (TODO:проверить — опционально, в оригинале отсутствует).

### Данные / API
ЭНДПОИНТЫ:
- **POST `api/checkins/`** (с trailing slash) — создание. Тело (после `createCheckinSchema.transform`): `{place_id: int, latitude, longitude, photo_key: string|null, comment: string}` (пустой коммент → `''`, не null). ВАЖНО: бэк ждёт `latitude`/`longitude`, НЕ `lat`/`lng`; `place_id` — int (фронт хранит string → `Number()`). Ответ → `CheckIn`.
- **GET `api/checkins/me/`** — мои чек-ины, DRF CursorPagination `{next, previous, results}`. cursor из next-URL через `extractCursor`.
- **POST `api/checkins/{id}/like/`** / **DELETE** — лайк/анлайк.
- **POST `api/upload/presign`** (БЕЗ trailing slash) — `{purpose, content_type, content_length}` → `{asset_id, upload_url, key, expires_in}`. Требует IsEmailVerified (403 если почта не подтверждена).
- **POST `api/upload/confirm`** (без slash) — `{asset_id}` → MediaAsset.
- **GET `api/media/{asset_id}`** — статус asset (404 если чужой asset).
- **PUT presigned R2 URL** — прямой PUT, `Content-Type` ОБЯЗАН совпадать с заявленным в presign (иначе SigV4 403). БЕЗ Authorization-заголовка (лишний хедер ломает подпись).

ФОРМАТЫ MediaAsset (`mediaAssetSchema`, бэк отдаёт одинаковый shape для confirm и detail):
`{id, purpose, status, failure_reason, url_original, url_feed, url_thumb, width, height, created_at, processed_at}` → маппится в `{asset_id, status, public_url (=url_feed||url_original), feed_url, thumb_url, original_url, failure_reason, width, height}`.
- Бэк-статусы `pending|processed|failed` → фронт `pending|ready|failed` (`processed→ready`).

ПОИНТЫ/ДОСТИЖЕНИЯ (`use-create-checkin.ts`):
- `points_delta` (optional в `CheckIn`): undefined → тост не показываем; 0 → идемпотентность (повтор в тот же день), тоста нет; >0 → `+N поинтов`; ≥15 → `+N поинтов — бонус!` с description `Первый в этом месте или с фото`.
- `unlocked_achievements` (optional, массив `{code, name, icon_url}`): на каждое — тост `🏆 {name}` (description `Новое достижение!`, duration 5000мс).
- Analytics `track("checkin_created", {place_id, points_delta})` шлётся всегда; `track("achievement_unlocked", {codes})` при анлоках.
- Инвалидация кэшей: achievements.me, checkins.feed, checkins.me, checkins.place(id), map.place(id), ME_QUERY_KEY, points.history.

RIVERPOD-ПРОВАЙДЕРЫ (целевая структура):
- `createCheckinControllerProvider` (новый, ≈ `useCreateCheckin`) — `mutate(input)`, при успехе инвалидирует `myCheckinsControllerProvider`, feed-провайдер, place-detail, профиль/баланс/поинты; показывает тосты поинтов/достижений.
- `imageUploadControllerProvider` (новый, ≈ `useImageUpload`) — стейт-машина фаз: idle→compressing→presigning→uploading→confirming→processing→ready/error; поллинг статуса.
- `myCheckinsControllerProvider` (есть) — пагинация + лайк.
- `checkinsRepositoryProvider` (есть) — нужно ДОБАВИТЬ метод `createCheckin`.
- НУЖЕН `mediaRepositoryProvider` (новый) — presign/confirm/status + R2 PUT.

### Бизнес-правила и edge-cases
- **ГЕО-ГЕЙТ ≤ 100 м**: `CHECKIN_RADIUS_METERS = 100` (точное значение из `features/map/lib/distance.ts`). Дистанция — Haversine (`haversineMeters`, R=6_371_000). UX-проверка на клиенте, финальную валидацию делает бэк. `isInRange = coords !== null && distance !== null && distance <= 100`.
- **submit disabled** при: `isPending || retrying || gps==="requesting" || !coords || !isInRange || photoBusy || photoSelectedButNotReady`. `photoBusy` = фаза compressing/presigning/uploading/confirming/processing. `photoSelectedButNotReady` = `photoKey !== null && phase !== ready && phase !== idle`.
- **photo_not_ready (400)**: бэк отбивает если `photo_key` передан, но MediaAsset ещё processing/uploading. Безопасно сабмитить только при idle/ready/error.
- **МАКС РАЗМЕР ФОТО**: `MAX_UPLOAD_BYTES = 10 * 1024 * 1024` (10 МБ). `MAX_RESIZE_DIMENSION = 2048`.
- **КОЛ-ВО ФОТО**: ровно одно (image-picker single-file; `files?.[0]`).
- **ФОРМАТЫ**: jpeg/png/webp/heic/heif (валидатор). compress пропускает PNG и файлы < 1 МБ.
- **ФОРМАТ ВАЙБА**: вайба в чек-ине НЕТ (см. Компоненты).
- **rate-limit/дубль-чек-ин**: дубль в то же место за тот же день → бэк отдаёт `points_delta=0` (идемпотентность), тоста нет. Явного rate-limit в клиентском коде нет — TODO:проверить серверный rate-limit (apps/checkins).
- **purpose enum**: `avatar | checkin | place | review` (НЕ `place_photo`). Для чек-ина — `checkin`.

### Адаптация под мобайл
- **compress** (web `browser-image-compression` + canvas) → Flutter пакет сжатия. TODO:проверить какой — кандидат `flutter_image_compress` (поддержка resize maxWidthOrHeight=2048, quality 0.85, конвертация форматов; HEIC→JPEG/WebP). Сохранить правила: не сжимать PNG, не сжимать < 1 МБ, best-effort (при ошибке — оригинал).
- **image-picker** (web File input + dnd) → `image_picker` пакет: `pickImage(source: gallery)` и `source: camera` (заменяют два скрытых input'а; allow_camera→кнопка камеры). Drag&drop не нужен.
- **r2-upload** (web XHR с upload progress) → Dio PUT с `onSendProgress` на presigned URL. Заголовок только `Content-Type` (точно равный presign content_type), без Authorization. Прогресс → `loaded/total`. R2 CORS на мобайле не требуется (CORS — браузерное; `R2_CORS.md` актуален только для веба).
- **геолокация** (browser `navigator.geolocation`) → Flutter geo-пакет (TODO:проверить — `geolocator`), strict-режим: при denied/error coords=null (без fallback на Астану `{51.169, 71.449}`). `GEO_OPTIONS`: enableHighAccuracy, timeout 8000мс, maximumAge 30000мс.
- **sonner** → `app_toast` (`lib/core/widgets/app_toast.dart`). Сопоставить success/error варианты, description, duration (достижения 5000мс).
- **dialog → bottom sheet**: центрированный модальный Dialog (`sm:max-w-md`) → `showModalBottomSheet` (scrollable, фон `AppColors.popover`, верхний хэндл, safe-area, padding под клавиатуру через `viewInsets`).
- **поллинг статуса**: web react-query `refetchInterval` → Timer/периодический Future в Riverpod-контроллере (1500мс, таймаут 60с).
# 08 — AI «Куда пойти» (фича `ai`)

> Источник истины: `D:/projects/go/userside/frontend/src/features/ai/*`.
> Цель порта: `lib/features/ai/...`.
> Текущий статус мобайла: **заглушка** — `lib/features/ai/presentation/ai_sheet.dart`
> рендерит только иконку Sparkles + текст «Скоро: персональные рекомендации».
> Реальной логики (input, чипы, запрос, карточки) НЕТ — портировать с нуля.

---

## AI «Куда пойти?» (sheet)
- Источник: `features/ai/components/ai-chat-sheet.tsx`, `ai-chat-input.tsx`,
  `suggestion-chips.tsx`, `recommendation-card.tsx`, `ai-fab.tsx`,
  `ai-nav-button.tsx`, `hooks/use-ai-recommend.ts`, `api.ts`, `schemas.ts`,
  `lib/ai-sheet-store.ts`, `lib/suggestions.ts`.
  Цель: `lib/features/ai/...`
- Достижимость: открывается из **двух** триггеров:
  1. **AI-FAB** на карте (`ai-fab.tsx`, монтируется в `map/components/city-map.tsx`,
     правый нижний угол: `absolute bottom-[13.5rem] right-3 z-20`, стек над геокнопкой и zoom).
  2. **AI-nav-button** — центральная кнопка таб-бара (`ai-nav-button.tsx`).
  - Оба триггера **не рендерят Sheet сами**, а пишут `open=true` в zustand-стор
    `useAiSheetStore`. Единственный инстанс `AiChatSheet` рендерится внутри
    `AiNavButton` (`{open && <AiChatSheet open={open} onOpenChange={setOpen} />}`).
    FAB только вызывает `setOpen(true)` — это сделано намеренно, чтобы при
    одновременном open от двух триггеров не было двух наложенных Sheet'ов.
  - **Стор `ai-sheet-store.ts`** (zustand): единственное поле `open: boolean` +
    `setOpen(open)`. Причина глобального стора: триггеры в разных ветках дерева
    (FAB поверх карты, nav-button в нижней навигации), общий родитель — корневой
    layout; плюс сторонние элементы (VibeFilterBar) подписываются, чтобы скрыться
    при открытом sheet.
  - **На мобиле:** zustand → Riverpod `Notifier<bool>` (например `aiSheetOpenProvider`)
    ИЛИ просто провайдер-функция открытия. Так как Flutter `showModalBottomSheet`
    императивен, достаточно метода `openAiSheet(context)` (как сейчас `showAiSheet`),
    а флаг `open` в Riverpod нужен лишь если другим виджетам (фильтр-бар) надо
    реагировать на открытие. Локальный чат-стейт (messages) НЕ персистится
    (`per EPIC 8.5`) — живёт в стейте экрана/Notifier'а sheet'а.

### Структура (сверху вниз)
Web-Sheet: `side="bottom"`, `h-[90vh]`, `flex flex-col gap-0`
(на `sm:` десктоп — side-right, max-w-md; на мобиле всегда bottom-sheet).

1. **Header** (`SheetHeader`, `border-b border-border pb-4`, внутр. padding p-4):
   - Title (`flex items-center gap-2`): иконка `Sparkles size-5 text-primary` +
     текст **«AI «Куда пойти?»»**.
   - Description (`text-muted-foreground`): **«Расскажите чего хочется — подберу
     2–3 места под настроение.»**
   - Крестик закрытия — встроен в `SheetContent` (top-3 right-3, см. sheet.tsx).
2. **Область сообщений/рекомендаций** (`flex-1 overflow-y-auto px-4 py-4 space-y-4`,
   `ref=scrollRef`):
   - Если `isEmpty` → `<SuggestionChips>` (стартовые подсказки).
   - Список `messages` (см. ChatMessage): user-бабблы справа, assistant —
     список `RecommendationCard` (или текст «ничего не нашлось»).
   - При `isPending` → индикатор «Думаю…» (3 пульсирующих лайм-дота).
   - При `error` → красный алерт-блок с `error.message`.
3. **Input-бар снизу** (`border-t border-border px-4 py-4`): `<AiChatInput>`.

Скролл: автоскролл вниз при изменении `messages.length` или `mutation.isPending`
(`scrollTo({ top: scrollHeight, behavior: "smooth" })`).
Safe-area + клавиатура: на мобиле bottom-sheet с `isScrollControlled: true`,
input-бар поднимается над клавиатурой (`MediaQuery.viewInsets.bottom` padding),
header/messages/input в `Column` с `Expanded` на области сообщений.

### Компоненты

**ai-fab** (`ai-fab.tsx`):
- Размер `h-12 w-12` (48×48), `rounded-full` (999), `border`.
- Фон `bg-primary` (lime), иконка `Sparkles size-5` цвета `text-primary-foreground`
  (тёмный `#0C1503`).
- Бордер `border-primary/40`. Тень/glow: `shadow-glow-accent-center`
  = `0 0 40px primary/.45` (центральное лайм-свечение).
- Hover `brightness-105`, active `opacity-90`, `transition-all`.
- `pointer-events-auto` (родитель `pointer-events-none`).
- onTap → `setOpen(true)`. aria «Открыть AI-помощник».

**ai-nav-button** (`ai-nav-button.tsx`):
- Центральный таб-бар-элемент: `flex-1 flex-col items-center justify-center gap-1`,
  `min-h-11` (44).
- Иконка `Sparkles size-6 strokeWidth=2` + подпись **«AI»** (`text-xs font-medium`).
- Цвет idle = `var(--text-mute)` (`#666970`), hover/active → `text-primary` (lime).
  (По заданию кнопка lime в центре TabBar — акцентируется при нажатии в lime;
  TODO:проверить требуется ли постоянная lime-заливка центра, в web idle серый.)
- НЕ меняет маршрут — открывает overlay поверх текущей страницы.
- onTap → `setOpen(true)`; рендерит `AiChatSheet` (lazy `dynamic`, ssr:false).

**suggestion-chips** (`suggestion-chips.tsx` + `lib/suggestions.ts`):
- Заголовок: `Sparkles size-4 text-primary` + текст
  **«Не знаете что спросить? Попробуйте:»** (`text-sm text-muted-foreground`).
- Чипы (`flex flex-wrap gap-2`), каждый — `rounded-full` (999),
  `border border-border bg-secondary/60`, `px-3 py-1.5`, `text-sm text-foreground`.
  Hover: `border-primary bg-secondary`. disabled: `opacity-50`.
- onTap чипа → `onPick(text)` → в web НЕ отправляет сразу, а кладёт текст в
  `inputValue` (поле input заполняется, юзер жмёт отправку сам).
  **ВАЖНО:** задание говорит «тап чипа→отправка», но реальный код — это
  заполнение input'а (`setInputValue(text)`), а не submit. Портируем как заполнение.
- **Стартовые подсказки (6 шт., точные строки из `suggestions.ts`):**
  1. «Тихое место для работы»
  2. «Куда пойти на свидание»
  3. «Где послушать живую музыку»
  4. «Кофейня с быстрым Wi-Fi»
  5. «Атмосферный бар вечером»
  6. «Куда сходить в выходные»

**recommendation-card** (`recommendation-card.tsx`):
- Карточка места. Подтягивает детали места через `usePlaceDetail(place_id)`
  (фича `map`) — **AI отдаёт только place_id/name/reasoning/vibe_match,
  фото/вайбы/координаты берутся отдельным запросом детали места.**
- Состояния:
  - `isLoading` → skeleton-карта (`h-32` фото + 2 строки).
  - `isError || !place` → `return null` (+ Sentry warning `ai_recommendation_missing_place`).
- Контейнер: `article overflow-hidden rounded-2xl bg-card ring-1 ring-border/40` (radius 32).
- **Фото:** `place.photos[0]` (`feed_url ?? url`), `h-32 w-full object-cover`.
  Если фото нет — блок не рендерится.
- **Тело:** `px-4 pt-4 pb-4 space-y-3`, фон — `featured-gradient` из вайбов места
  (radial-gradient из `getFeaturedGradient`, см. ниже).
  - Заголовок-строка: `h3 place.name` (`text-base font-semibold`) + справа
    **дот вайба** `size-3 rounded-full` цвета `VIBE_COLORS[vibeKey].value`.
    `vibeKey = recommendation.vibe_match ?? place.primary_vibe`.
  - **Блок «почему» (reasoning):** `flex gap-2 rounded-xl border border-primary/30
    bg-primary/5 p-3 backdrop-blur-sm` — иконка `Sparkles size-4 text-primary` +
    текст `recommendation.reasoning` (`text-sm leading-relaxed text-foreground/90`).
  - **Кнопка** `variant="secondary" w-full`: иконка `MapPin size-4` + **«Открыть на карте»**.
    onTap → `onOpenOnMap(place.id)`.
- Дистанция: **в карточке НЕ отображается** (задание упоминает «дистанцию», но в коде
  её нет — карточка показывает фото/название/вайб-дот/reasoning/кнопку). TODO:проверить
  нужна ли дистанция на мобиле — в web-источнике отсутствует.

**ai-chat-input** (`ai-chat-input.tsx`):
- Строка `flex items-center gap-2`.
- Поле: автоувеличивающаяся textarea (`react-textarea-autosize`, minRows 1, maxRows 5).
  `flex-1 resize-none rounded-2xl px-4 py-2.5 leading-tight` (radius 24, высота ≈44 на 1 строке).
  Фон `bg-input/40 border border-input`, текст `text-foreground`,
  placeholder `text-muted-foreground` = **«Атмосферный бар в районе пешком...»**.
  Focus: лайм-кольцо `ring-2 ring-ring/60`. disabled: `opacity-60`.
- Кнопка отправки: `Button size="icon"`, `size-11` (44), `rounded-2xl` (24),
  фон primary (lime), иконка `Send size-5`. disabled когда `disabled || text.trim() == ""`.
- Поведение: Enter (без Shift, без IME-композиции) → submit; Shift+Enter → перенос.
  При submit: trim, отправить, очистить поле.
- Контролируемость: поддерживает внешний `value`/`onValueChange` (для подстановки
  из чипа) ИЛИ внутренний стейт.

### Визуальные токены
**Цвета (CSS → AppColors):**
| CSS / Tailwind | значение | AppColors |
|---|---|---|
| `--background` | `#0B0D13` | `AppColors.background` |
| `--card` / `bg-card` | `#1D1F26` | `AppColors.surface` (--card/--muted) |
| `--secondary` / `bg-secondary` | `#2B2E36` | `AppColors.surfaceHi` |
| `--popover` | `#16181F` | popover-токен |
| `--foreground` | `#F4F5F9` | `AppColors.foreground` |
| `--muted-foreground` / `text-muted-foreground` | `#A1A4AC` | `AppColors.textDim` |
| `--text-mute` (nav idle) | `#666970` | `AppColors.textMute` |
| `--primary`/`accent`/lime | `#B0EE65` | `AppColors.primary` |
| `--primary-foreground` | `#0C1503` | `AppColors.primaryForeground` |
| `--destructive` (error text) | `#F4514F` | `AppColors.destructive` |
| `--border` | border @45% | `AppColors.border` |
| `--ring` (focus) | lime-производный | TODO:проверить точный --ring токен |
| `bg-input` | input-токен @40% | TODO:проверить --input в app_colors.dart |

Error-алерт в web использует `red-500` (Tailwind), не токен — на мобиле маппим
на `AppColors.destructive` (#F4514F) с фоном `/10` и бордером `/40`.

**Vibe-цвета (дот + градиент карточки)** — из `map/lib/vibe-colors.ts`, OKLCH:
| vibe | value (OKLCH) | label |
|---|---|---|
| calm | `oklch(0.78 0.10 230)` | Спокойно |
| active | `oklch(0.74 0.18 35)` | Движ |
| productive | `oklch(0.78 0.10 280)` | Продуктивно |
| romantic | `oklch(0.78 0.14 360)` | Романтично |
| musical | `oklch(0.78 0.18 320)` | Музыка |
| gaming | `oklch(0.82 0.16 100)` | Игры |
| networking | `oklch(0.82 0.12 165)` | Нетворкинг |

(Задание-хедер даёт hex-аналоги: calm #6EC3EB, active #FF7957, productive #AAB1F7,
romantic #FF8FB4, musical #E98DFE, gaming #DDC52B, networking #70DDB1 — использовать
из `AppColors`/vibe-маппинга.)

**Радиусы (→px):** chip `rounded-full`=999; textarea/send-button/`rounded-2xl`=32
(NB: проектный маппинг 2xl=32, web-комментарий считал 24 — следуем CLAUDE.md: **32**.
TODO:проверить визуально, на скрине input выглядит ≈24); reasoning-блок `rounded-xl`=24;
карточка `rounded-2xl`=32; user-баббл `rounded-2xl rounded-br-sm`; FAB `rounded-full`=999.

**Отступы (→px):** sheet/footer/scroll `px-4`/`py-4`=16; header `pb-4`=16;
chip `px-3 py-1.5`=12/6; reasoning `p-3`=12; карточка тело `px-4 pt-4 pb-4`=16;
input `px-4 py-2.5`=16/10; gap'ы `gap-2`=8, `gap-3`=12, `space-y-3`=12, `space-y-4`=16.

**Размеры:** FAB 48×48, send-button 44×44, nav-icon 24, sparkles header 20,
vibe-дот 12, фото карточки h-32=128.

**Типографика:** Geist. Title — base/semibold; description/reasoning/chip/user-bubble
`text-sm`=14; nav-подпись `text-xs font-medium`=12; place name `text-base font-semibold`=16.

**Тени:** FAB — `shadow-glow-accent-center` = `0 0 40px primary/.45`.
(Sheet — стандартные `shadow-float`/glass из дизайн-системы.)

**Glass/blur:** reasoning-блок `backdrop-blur-sm`. Sheet-контент — стандартный
glass дизайн-системы (`glass #0F1117@78% blur24`). На мобиле → `BackdropFilter`.

**Бордеры:** header/footer `border-border` (низ/верх); карточка `ring-1 ring-border/40`;
reasoning `border-primary/30`; chip `border-border`; input `border-input`.

**Glow FAB:** центральное лайм-свечение `0 0 40px AppColors.primary @45%`
(на мобиле — `BoxShadow(color: primary.withOpacity(.45), blurRadius: 40, spreadRadius: 0)`).

### Состояния
- **loading / «думает»** (`mutation.isPending`): три пульсирующих дота
  `size-2 rounded-full bg-primary` (animation-delay 0/150/300ms) + текст «Думаю…»
  (`text-sm text-muted-foreground`). НЕ стриминг — обычный спиннер-плейсхолдер,
  пока ждём один JSON-ответ. На мобиле: 3 `AnimatedOpacity`/анимированных дота +
  «Думаю…». На время загрузки input и чипы `disabled`.
- **empty** (`messages.length==0 && !isPending && !error`): показываем `SuggestionChips`
  (заголовок + 6 чипов).
- **error** (`mutation.error`): красный алерт `role=alert`
  `rounded-xl border-red-500/40 bg-red-500/10 px-4 py-3 text-sm text-red-200`
  с `error.message`. На мобиле → блок в ленте сообщений (НЕ тост в web; см. адаптацию).
- **success**: assistant-сообщение с N `RecommendationCard` (или текст «Ничего
  подходящего не нашлось. Попробуйте другой запрос.» если `recommendations.length==0`).

### Интеракции и анимации
- Тап FAB / nav-button → `setOpen(true)` → открыть sheet.
- Тап чипа → заполнить input текстом подсказки (НЕ авто-submit — см. примечание).
- Отправка (`handleSubmit`): добавить user-message в `messages`, вызвать
  `mutation.mutate(text)`; в `onSuccess` добавить assistant-message с `data.items`.
- **Стриминг:** ОТСУТСТВУЕТ. `api.ts` — обычный `POST` + `.json()`, не SSE/stream.
  Ответ приходит целиком (Sonnet 5–15с, timeout 30с). «Думаю…» — фейк-индикатор
  ожидания, не токен-стриминг.
- Тап рекомендации → кнопка «Открыть на карте»: `onOpenOnMap(place.id)` →
  закрыть sheet (`onOpenChange(false)`) + `router.push("/?placeId=<id>")` (карта
  с открытым place-sheet). На мобиле → закрыть sheet + навигация на карту с
  `placeId` (открытие place-sheet выбранного места).
- Автоскролл вниз на новое сообщение / при появлении индикатора.
- Тосты: в web ошибки показываются inline-алертом (НЕ sonner). На мобиле допустимо
  inline-блок ИЛИ `app_toast` (см. адаптацию). TODO:проверить требование задания на тост.
- Хаптика: в web нет. На мобиле — лёгкая хаптика на отправку/открытие
  (опционально, не в источнике). TODO:проверить нужно ли.

### Данные / API
- **Эндпоинт:** `POST api/ai/recommend` (`api.ts`, `requestRecommendations(query)`).
  - `timeout: 30_000` (глобальный дефолт 15с поднят до 30с — Sonnet медленный).
  - `retry: { limit: 0 }` — НЕ ретраить (AI неидемпотентен + платный + rate-limited).
  - **Не стриминг.** Один POST, ответ `.json()`, валидируется `aiResponseSchema`.
- **Request** (`schemas.ts` `aiRequestSchema`): `{ query: string }`, `min(1).max(500)`.
- **Response** (`aiResponseSchema`):
  ```
  {
    items: AiRecommendation[]  // max 10
    request_id: number (int)
  }
  ```
  `AiRecommendation` (бэк-формат → transform):
  - Бэк: `{ place_id: number(int), name: string, reasoning: string(min1),
    vibe_match: string[] (default []) }`.
  - После transform (то, с чем работает UI):
    - `place_id` → **string** (`String(place_id)`; usePlaceDetail принимает string).
    - `name: string`, `reasoning: string`.
    - `vibe_match` → **один primary Vibe или null** (первый известный из enum;
      неизвестные/галлюцинированные вайбы фильтруются `vibeSchema.safeParse`).
    - `vibe_match_all` → массив всех известных вайбов (для возможных чипов).
- **query-keys** (`query-keys.ts`): `aiKeys.recommend(query) = ["ai","recommend",query]`;
  mutation key `["ai","recommend"]`.
- **→ Riverpod (`use-ai-recommend`):** web использует `useMutation`. На мобиле →
  `AsyncNotifier`/метод в Notifier'е sheet'а: `Future<AiResponse> recommend(String query)`
  через `core/network/api_client.dart` (dio): `POST api/ai/recommend`,
  `data: {query}`, `connectTimeout/receiveTimeout = 30s`, без ретраев.
  Парсинг dio-ответа freezed-моделью `AiResponse`/`AiRecommendation` с JsonKey
  для `place_id`/`vibe_match`/`request_id` (snake_case) и кастом-конвертацией
  place_id int→String, vibe_match list→первый известный Vibe + полный список.
  Аналитика: web шлёт `track("ai_query_sent", { query_len })` в onSuccess.

### Бизнес-правила и edge-cases
- **preferred_vibes / онбординг:** В клиентском контракте `/api/ai/recommend`
  ПЕРЕДАЁТСЯ ТОЛЬКО `{ query }` — персонализация (preferred_vibes, контекст
  пользователя) делается на бэке. Деградация без онбординга не нужна на клиенте.
  TODO:проверить требует ли бэк auth/preferred_vibes (apps/ai/services/recommend.py
  не читался — клиент шлёт только query).
- **Геолокация в контексте:** клиент НЕ шлёт координаты в запрос (только query).
  TODO:проверить нужен ли гео-контекст на мобиле — в web-источнике он не передаётся.
- **Rate-limit:** 429 → `AiError{kind:"rate_limit"}`, читает заголовок `retry-after`.
  Сообщения: с retryAfter → «Лимит 10 запросов в час. Попробуйте через N сек.»,
  иначе → «Лимит 10 запросов в час. Попробуйте позже.».
- **Пустой ввод:** input trim'ится; пустой/только-пробелы → send заблокирован
  (кнопка disabled, Enter игнорится). Сервер тоже отклонит (`min(1)`).
- **model_bad_output:** ZodError (невалидный JSON от модели) ИЛИ HTTP 502 →
  «AI ответил странно. Попробуйте переформулировать запрос.».
- **timeout:** не-HTTP ошибка с /timeout/ в message → «AI думает дольше обычного.
  Попробуйте ещё раз.».
- **generic:** не-HTTP без timeout → «Не удалось получить ответ. Проверьте интернет.»;
  прочий HTTP статус → «Ошибка сервера (N). Попробуйте ещё раз.».
- **Пустые items:** ответ с `items: []` валиден → assistant показывает текст
  «Ничего подходящего не нашлось. Попробуйте другой запрос.».
- **Рекомендация на удалённое/недоступное место:** `usePlaceDetail` падает →
  `RecommendationCard` рендерит `null` (карточка молча скрывается + Sentry warning).
- **vibe_match null:** дот красится по `place.primary_vibe` (фолбэк), который сам
  имеет default `'calm'`.
- **max items:** схема режет до 10; промпт обещает 2–3.
- **Чат не персистится** (EPIC 8.5): закрыл sheet → история сбрасывается
  (web хранит `messages` в локальном `useState` sheet'а).

### Адаптация под мобайл
- **zustand `ai-sheet-store` → Riverpod.** Для императивного открытия достаточно
  `showAiSheet(context)` (как сейчас). Если фильтр-бар/другие виджеты должны знать
  об открытии — добавить `aiSheetOpenProvider` (`Notifier<bool>`); FAB и центральная
  таб-кнопка вызывают `notifier.setOpen(true)` и/или `showAiSheet`.
- **web Sheet (bottom, h-90vh) → Flutter `showModalBottomSheet`** с
  `isScrollControlled: true`, скруглением верхних углов (radius 32), drag-handle,
  и высотой ~0.9 экрана. Column: header (фикс) / Expanded(messages, scroll) /
  input-бар (поднимается над клавиатурой через `viewInsets.bottom`).
- **hover → pressed:** все hover-эффекты (chip border→primary, FAB brightness,
  nav-button → primary) маппим на pressed/`InkWell`/`AnimatedContainer`.
- **sonner/тост:** в web ошибка — inline-алерт в ленте. На мобиле сохранить
  inline-алерт (ближе 1:1); при необходимости дублировать `app_toast` для
  rate-limit/network. TODO:проверить предпочтение.
- **Местозависимость:** `RecommendationCard` зависит от фичи `map`
  (`usePlaceDetail`, `VIBE_COLORS`, `getFeaturedGradient`). На мобиле карточка
  должна звать порт `usePlaceDetail` (place-detail провайдер) и переиспользовать
  vibe-цвета/градиент из map-фичи — НЕ дублировать палитру.
- **«Открыть на карте»:** вместо `router.push("/?placeId=")` — закрыть sheet +
  навигация (go_router) на таб карты с аргументом `placeId`, который открывает
  place-sheet выбранного места.
- **Иконки:** Sparkles/Send/MapPin → `lucide_icons_flutter` (`LucideIcons.sparkles`,
  `.send`, `.mapPin`).
- **TextareaAutosize (minRows1/maxRows5)** → `TextField` с `maxLines: 5`,
  `minLines: 1`, `keyboardType: multiline`, отправка по кнопке (Enter-submit на
  мобиле обычно не нужен — оставить только кнопку Send; TODO:проверить).
# 09 — Геймификация (Лидерборд, Достижения, История поинтов)

Порт фичей `leaderboard`, `achievements`, `points` из Next.js (`../frontend/src`).
Статус мобайла: **НЕ портировано** (есть только `lib/features/points/status_helpers.dart`
— фолбэк deriveStatusFromPoints; директорий `leaderboard`/`achievements` нет).

Общие источники истины:
- Лидерборд: `../frontend/src/features/leaderboard/*`, роут `app/(app)/leaderboard/page.tsx`
- Достижения: `../frontend/src/features/achievements/*`, роут `app/(app)/profile/achievements/page.tsx`
- Поинты: `../frontend/src/features/points/*`, роут `app/(app)/profile/points/page.tsx` (+ `loading.tsx`)
- Бейджи: `../frontend/src/components/brand/status-badge.tsx`, `points-badge.tsx`

---

## Лидерборд (route)
- Источник: `app/(app)/leaderboard/page.tsx`, `features/leaderboard/{api,schemas,query-keys,hooks}.ts`, `components/leaderboard-list.tsx`, `components/leaderboard-row.tsx`
  Цель: `lib/features/leaderboard/...`
- Достижимость: из профиля (Link на `/leaderboard`); кнопка «Назад в профиль» (`ArrowLeft` + текст) ведёт на `/profile`. Гард — авторизованная зона `(app)`.

### Структура (сверху вниз)
1. Ссылка «← Назад в профиль» (`text-sm text-muted-foreground`, иконка `size-4`).
2. Шапка: `h1` «Рейтинг» (`text-3xl font-bold leading-[1.05]`, на md `text-4xl`), подзаголовок «Кто активнее всех в городе» (`text-sm text-muted-foreground`, `mt-1`).
3. Переключатель табов: грид 2 колонки, gap-1, `rounded-lg border bg-card p-1`. Кнопки «Все» (global) / «Друзья» (friends), высота `h-9`, `rounded-md`, активная — `bg-secondary text-foreground`, неактивная — `text-[--text-mute]`.
4. Список (`LeaderboardList`) выбранного таба. Пустой текст: global → «Пока никого нет в рейтинге.», friends → «Добавьте друзей, чтобы соревноваться.»
- Контейнер: `max-w-2xl space-y-6 p-4 pb-28` (нижний отступ pb-28=112px под TabBar). Скролл вертикальный. Пагинация — кнопка «Показать ещё» (НЕ авто-скролл). Pull-refresh в оригинале нет → добавить на мобайле (см. адаптацию).

### Компоненты
**leaderboard-row** (`LeaderboardRowItem`) — `Link` на `/profile` если это я, иначе `/users/{id}`:
- Контейнер: `flex items-center gap-3 rounded-lg border bg-card p-3`, hover `brightness-110`. Если isMe → `border-primary/50 shadow-glow-accent`.
- Ранг: `w-7` фикс, по центру, `font-mono text-sm tabular-nums`. Топ-3 (rank<=3) → `font-semibold text-primary`, иначе `text-[--text-mute]`.
- Аватар: `UserAvatar` `size-10` (48px по конвенции size-12=48 → size-10=40px), shrink-0.
- Имя+статус (flex-1, min-w-0): строка имени `truncate font-medium` + если isMe мини-лейбл «вы» (`text-mono-label text-primary`). Под именем, если есть `status` → `truncate text-xs text-muted-foreground` с `status.name`.
- Поинты: `shrink-0 font-semibold tabular-nums`, формат `toLocaleString("ru-RU")` (разделитель тысяч — неразрывный пробел, напр. «1 234»).

### Визуальные токены
- bg-card → `AppColors.card` (#1D1F26); border → `AppColors.border`.
- bg-secondary (активный таб) → `AppColors.surfaceHi` (#2B2E36); text-foreground → `AppColors.foreground`.
- text-[--text-mute] → `AppColors.textMute` (#666970); text-muted-foreground → `AppColors.textDim` (#A1A4AC).
- text-primary → `AppColors.primary` (#B0EE65).
- Радиусы: rounded-lg=16, rounded-md=12, full=999 (аватар).
- Отступы: p-3=12, p-4=16, gap-3=12, gap-1=4, space-y-6=24, space-y-2=8, pb-28=112.
- Типографика: ранг и поинты — mono/`tabular-nums`; «вы» — mono-label (mono + UPPERCASE + letter-spacing .08em).
- Тени: isMe → `shadow-glow-accent` (свечение primary). TODO:проверить точные параметры shadow-glow-accent (НЕ shadow-glow-accent-center) в globals.css — в app_colors.dart его нет.
- Бордеры: isMe → `border-primary/50` (primary с alpha 0.5).

### Состояния
- loading: `LeaderboardList` рисует 8 скелетонов `h-[58px] w-full rounded-lg` (space-y-2).
- empty: текст `text-sm text-muted-foreground` (см. emptyText выше).
- error: текст «Не удалось загрузить рейтинг.» (`text-sm text-destructive`). Тоста нет.
- success: список строк + опц. кнопка «Показать ещё».

### Интеракции и анимации
- Тап строки → профиль (`/profile` для себя, `/users/{id}` для других).
- hover brightness-110 → на мобайле pressed-состояние.
- Кнопка «Показать ещё» (`Button variant="secondary" w-full`), при загрузке disabled + текст «Загрузка…».
- Хаптики в оригинале нет.

### Данные / API
- GET `api/leaderboard` (global), GET `api/leaderboard?offset={offset}`.
- GET `api/leaderboard/friends`, `?offset={offset}`.
  ⚠ Пути БЕЗ trailing slash (иначе 404 — `social/urls.py`).
- Пагинация: **LimitOffsetPagination** (DRF). `next` — полный URL с query-параметром `offset` (НЕ cursor). Достаём `offset` из `new URL(next).searchParams.get("offset")` (фолбэк-regex `[?&]offset=(\d+)`).
- Схема страницы: `{ count?, next: string|null, previous: string|null, results: LeaderboardRow[] }`.
- Схема строки (после `.transform`): `{ rank:int, id:int, display_name:string, avatar_url:string, points:int, status: UserStatus|null }`.
  Нормализация бэка: `display_name = display_name ?? public_name ?? ""`; `avatar_url = avatar_url ?? ""`; `points` default 0; `status` default null.
- Хуки: `useGlobalLeaderboard` / `useFriendsLeaderboard` — `useInfiniteQuery`, staleTime 30_000мс, queryKey `["leaderboard","global"|"friends"]`.
- → Riverpod: два `AsyncNotifier` (или один параметризованный) с offset-пагинацией; ключ глобал/друзья. `me.id` берётся из auth-провайдера для подсветки «вы».

### Бизнес-правила и edge-cases
- Подсветка текущего юзера: `row.id === me?.id` → `isMe`. Меняет ссылку (на свой профиль), бордер/glow, добавляет лейбл «вы».
- Топ-3 по рангу (rank<=3) — primary-акцент на номере.
- Формат поинтов — локаль ru-RU (тысячи через неразрывный пробел).
- Статус-пороги — см. секцию «Поинты» (status thresholds общие).

### Адаптация под мобайл
- hover→pressed; pull-to-refresh (RefreshIndicator) поверх списка.
- offset-infinite-query → Riverpod AsyncNotifier с методом `loadMore()`; кнопка «Показать ещё» или авто-подгрузка при достижении конца.
- Аватар — переиспользовать общий `UserAvatar`-аналог из core/widgets.

---

## Достижения (route)
- Источник: `app/(app)/profile/achievements/page.tsx`, `features/achievements/{api,schemas,query-keys}.ts`, `hooks/use-achievements.ts`, `components/achievement-card.tsx`, `components/achievements-grid.tsx`
  Цель: `lib/features/achievements/...`
- Достижимость: из профиля (Link `/profile/achievements`); кнопка «Назад в профиль» → `/profile`. Гард — зона `(app)`.

### Структура (сверху вниз)
1. Ссылка «← Назад в профиль».
2. Шапка: `h1` «Достижения». Подзаголовок: если totalCount>0 → «Получено {unlocked} из {total} — бейджи не сгорают между сезонами», иначе → «Бейджи за активность».
3. Грид (`AchievementsGrid`): `grid-cols-1 gap-3`, на sm → `grid-cols-2`.
- Контейнер: `max-w-2xl space-y-6 p-4` (БЕЗ pb-28). Скролл вертикальный. Пагинации НЕТ — отдаётся весь каталог.
- Аналитика: `track("achievements_viewed")` в useEffect при монтировании.

### Компоненты
**achievement-card** (`AchievementCard`):
- Контейнер: `relative flex flex-col gap-3 rounded-2xl border p-4`, transition-opacity. Unlocked → `bg-card`, locked → `bg-card/60`.
- Индикатор в углу (`absolute right-3 top-3`): unlocked → `Check` `size-5 text-primary strokeWidth=3`; locked → `Lock` `size-4 text-muted-foreground`.
- Иконка: круг `size-14 rounded-full`, unlocked → `bg-primary/15`, locked → `bg-muted`. Внутри:
  - если `icon_url` → `<Image>` 32×32 (`size-8`), locked → `grayscale opacity-60`.
  - fallback → иконка `Trophy` `size-7`, unlocked `text-primary` / locked `text-muted-foreground`.
- Заголовок: `h3 font-semibold leading-tight`, locked → `text-muted-foreground`.
- Описание: `text-xs text-muted-foreground`.
- Если unlocked → строка «Получено {дата}» (`text-xs text-primary`), дата `toLocaleDateString("ru-RU", {day:"numeric",month:"long",year:"numeric"})` → напр. «3 июня 2026 г.».
- Прогресс-бара НЕТ — состояние бинарное locked/unlocked.

### Визуальные токены
- bg-card → `AppColors.card`; bg-card/60 → card с alpha 0.6; bg-muted → `AppColors.muted` (=surface); bg-primary/15 → primary alpha 0.15.
- text-primary → `AppColors.primary`; text-muted-foreground → `AppColors.textDim`.
- Радиусы: rounded-2xl=32, full=999 (круг иконки).
- Отступы: p-4=16, gap-3=12, right-3/top-3=12, space-y-1=4. Размеры: size-14=56, size-8=32, size-7=28, size-5=20, size-4=16.
- Типографика: НЕ mono (обычный Geist). leading-tight у заголовка.
- Glow: spec в задании — иконки достижений могут иметь `shadow-glow-accent-center` (0 0 40px primary/.45). ⚠ В текущем web-коде карточки glow на иконке НЕ применён (только bg-primary/15). TODO:проверить — добавлять ли glow вокруг иконки unlocked-карточки на мобайле.

### Состояния
- loading (`AchievementsGrid`): 5 скелетонов `h-44 rounded-2xl` в гриде (cols-1/sm:cols-2).
- empty: каталог всегда непуст (мок из 5), но при пустом массиве просто пустой грид.
- error: карточка `rounded-xl border bg-card p-6 text-center` с «Не удалось загрузить достижения.» + текст ошибки (`error.message` или «Попробуйте позже») + `Button variant="outline" size="sm"` «Повторить» (вызывает refetch). Тоста нет.
- success: грид карточек.

### Интеракции и анимации
- Карточки НЕ кликабельны (нет тапа на профиль/детали).
- Locked-достижения: всегда видны (не grayscale всей карточки — только иконка), чтобы юзер видел цель. Замок в углу.
- transition-opacity на смену состояния.
- Хаптик/тостов нет.

### Данные / API
- ⚠ **Бэка ещё НЕТ** — `api.ts` отдаёт мок (`Promise.resolve`):
  - `fetchAchievementsCatalog()` → MOCK_CATALOG (5 ачивок, см. ниже).
  - `fetchMyAchievements()` → `[]` (пустой; для теста UI подменить).
- Ожидаемые реальные эндпоинты (по комментариям): каталог `AchievementSerializer`, мои `UserAchievementSerializer` (`apps/gamification/serializers/achievements.py`). TODO:проверить точные пути эндпоинтов когда появится бэк.
- Схемы:
  - `Achievement`: `{ code:string, name:string, description:string, icon_url:string(url)|null, order:int }`. name/description уже локализованы (name_ru).
  - `UserAchievement`: `{ achievement: Achievement, unlocked_at: datetime(offset) }` (alias created_at).
  - `AchievementWithStatus` (UI-merge): `Achievement & { unlocked_at: string|null }`.
  - `AchievementMini` (для unlock-тоста в ответе чек-ина): `{ code, name, icon_url }` — опционально.
- Хук `useAchievements`: `useQueries` (2 параллельных) — catalog (staleTime 30мин) + me (staleTime 5мин), оба `enabled: Boolean(accessToken)`. Merge по `code` (Map для O(1)): для каждого из каталога → `unlocked_at = unlockedByCode.get(code) ?? null`. Порядок — как пришёл с бэка (бэк сортирует по `order`). `isPending = catalog||me pending`; `isError = catalog||me error`.
- query-keys: `["achievements","catalog"]`, `["achievements","me"]`.
- → Riverpod: два провайдера (catalog + my) или один объединяющий AsyncNotifier, выдающий `List<AchievementWithStatus>`. Инвалидация `me` после чек-ина/отзыва (см. use-create-checkin).

### MOCK-каталог (5 ачивок — порядок по `order`)
| code | name | description | order |
|---|---|---|---|
| pioneer | Первооткрыватель | Чек-ины в 5+ разных мест | 10 |
| critic | Ресторанный критик | 15+ отзывов с фото | 20 |
| night_watch | Ночной дозор | 10+ чек-инов после 00:00 | 30 |
| social_butterfly | Душа компании | 5+ принятых заявок в друзья | 40 |
| paparazzi | Папарацци | 50+ фото и 100+ лайков | 50 |
> icon_url у всех мок-ачивок = null → рендерится fallback `Trophy`.

### Бизнес-правила и edge-cases
- unlocked = `unlocked_at !== null`.
- `unlockedCount` = число с `unlocked_at !== null`; `totalCount` = длина каталога — для подзаголовка.
- Локализация name/description приходит с бэка — НЕ переводить на фронте.
- icon_url nullable → fallback Trophy.
- На мобайле: пока бэка нет — портировать с мок-данными в repository (либо TODO:проверить — оставить заглушку).

### Адаптация под мобайл
- hover нет → pressed нет (карточки не кликабельны).
- `useQueries` → Riverpod (например `FutureProvider`/`AsyncNotifier` объединяющий два repo-вызова, gate по accessToken).
- `next/image` → `CachedNetworkImage` с grayscale-фильтром для locked (ColorFiltered + ColorFilter.matrix saturation 0) и opacity 0.6.

---

## История поинтов (route)
- Источник: `app/(app)/profile/points/page.tsx` (+ `loading.tsx`), `features/points/{api,schemas,status-schema,query-keys}.ts`, `hooks/use-points-transactions.ts`, `components/points-history-list.tsx`, `lib/reason-meta.ts`
  Цель: `lib/features/points/...` (частично есть: `status_helpers.dart`).
- Достижимость: из профиля (Link `/profile/points`); кнопка «Назад в профиль» → `/profile`. Гард — зона `(app)`.

### Структура (сверху вниз)
1. Ссылка «← Назад в профиль».
2. Шапка (`flex items-center justify-between gap-4`): слева блок `h1` «Поинты» + подзаголовок «Начисления за активность»; справа — `PointsBadge` (variant `gradient`, animateChange) с `me.points ?? 0`. Пока me грузится — `Skeleton h-7 w-16 rounded-full`.
3. Список (`PointsHistoryList`).
- Контейнер: `max-w-2xl space-y-6 p-4`. Скролл вертикальный. Пагинация — кнопка «Загрузить ещё» (cursor). Аналитика `track("points_history_viewed")` при монтировании списка.

### Компоненты
**points-history-row** (`PointsRow`):
- Контейнер: `flex items-center gap-3 rounded-xl border bg-card p-4`.
- Иконка причины: круг `size-10 rounded-full`. Positive (delta>=0) → `bg-primary/15 text-primary`; negative → `bg-red-500/20 text-red-300`. Внутри иконка причины (`size-5 strokeWidth=2.25`) из reason-meta.
- Текст (flex-1, min-w-0): `label` (`truncate font-medium`) + под ним относительная дата `text-xs text-muted-foreground` (`formatDistanceToNow(created_at, {addSuffix:true, locale: ru})` → напр. «5 минут назад»).
- Дельта: `shrink-0 text-base font-semibold tabular-nums`. Positive → `text-primary` и префикс «+»; negative → `text-destructive` без «+» (минус уже в числе). aria-label «плюс/минус {abs(delta)} поинтов».

### Визуальные токены
- bg-card → `AppColors.card`; border → `AppColors.border`.
- bg-primary/15, text-primary → `AppColors.primary` (alpha 0.15 фон).
- negative фон `bg-red-500/20` → ⚠ tailwind red-500 (#EF4444 @20%), текст `text-red-300` (#FCA5A5). НЕ destructive-токен в круге! Дельта-число при этом использует `text-destructive` (`AppColors.destructive` #F4514F). TODO:проверить — на мобайле круг негатива red-500/20+red-300 (хардкод вне палитры) либо унифицировать с destructive.
- Радиусы: rounded-xl=24, full=999 (круг). Размеры: size-10=40, size-5=20, h-7=28, w-16=64.
- Отступы: p-4=16, gap-3=12, gap-4=16, space-y-6=24, space-y-2=8.
- Типографика: дельта-число `tabular-nums` (mono-выравнивание цифр), `text-base font-semibold`; label — обычный font-medium. Дата text-xs.

### Состояния
- loading списка (`PointsHistoryList`): 5 скелетонов `h-16 w-full rounded-xl` (space-y-2).
- loading route (`points/loading.tsx`): `space-y-6 p-6` → шапка-ряд (`Skeleton h-7 w-40` заголовок + `h-7 w-16 rounded-full` бейдж) + 6 скелетонов `h-14 w-full rounded-xl` в `space-y-3`.
- empty: карточка `rounded-xl border bg-card p-8 text-center` с «Поинтов пока нет. Сделайте первый чек-ин, чтобы получить +5.»
- error: карточка `rounded-xl border bg-card p-6 text-center` «Не удалось загрузить историю поинтов.» + error.message/«Попробуйте позже» + `Button variant="outline" size="sm"` «Повторить» (refetch). Тоста нет.
- success: `<ul>` строк + опц. кнопка «Загрузить ещё».

### Интеракции и анимации
- Строки НЕ кликабельны.
- Кнопка «Загрузить ещё» (`Button variant="outline" w-full`), disabled + «Загрузка…» при `isFetchingNextPage`.
- `PointsBadge` с `animateChange` — pulse scale 1→1.18→1 (600ms ease-out) при росте points.
- Хаптик/тостов нет.

### Данные / API
- GET `api/users/me/points` с query `cursor` (опц.) и `limit` (опц., до 50 по ТЗ 9.3).
- Пагинация: **CursorPagination** (DRF, как checkins/events). `next` — полный URL; достаём `new URL(next).searchParams.get("cursor")`. `initialPageParam = null`.
- Схема страницы `PointsPage`: `{ next:string|null, previous:string|null, results: PointsTransaction[] }`.
- Схема транзакции `PointsTransaction`: `{ id:int, delta:int, reason:string, ref_type:string(""), ref_id:int|null, created_at: datetime(offset) }`.
  ⚠ `reason` — `z.string()` (НЕ enum), чтобы новые reason'ы бэка не роняли парсинг; неизвестные → fallback в reason-meta.
- Хук `usePointsTransactions`: `useInfiniteQuery`, queryKey `["points","history"]`, `enabled: Boolean(accessToken)`, staleTime 60_000.
- → Riverpod: AsyncNotifier с cursor-пагинацией (метод loadMore), gate по accessToken. `me.points` для шапочного бейджа — из auth-провайдера.

### Бизнес-правила и edge-cases — reason-meta (ВСЕ причины)
KNOWN_REASONS = `checkin`, `first_checkin`, `friend_added`, `review_posted`.
Маппинг `REASON_META` (label + lucide-иконка):
| reason | label (RU) | icon (lucide) |
|---|---|---|
| checkin | Чек-ин | MapPin |
| first_checkin | Первый чек-ин в этом месте | Star |
| friend_added | Новый друг | UserPlus |
| review_posted | Опубликован отзыв | MessageSquare |
| *(неизвестный)* | humanize(reason) — snake_case → «Capitalized Words» (англ., без перевода) | CircleHelp |

- `getReasonMeta(reason)`: вернёт REASON_META[reason] или fallback `{label: humanize(reason), icon: CircleHelp}`. В dev — `console.warn` о неизвестном reason; в проде молча.
- Формат дельты: positive (delta>=0) — префикс «+» + число, цвет primary; negative — число как есть (с «-»), цвет destructive. Круг иконки: positive primary/15, negative red-500/20.
- Empty-CTA упоминает «+5» за первый чек-ин.

### Статус-пороги (status-schema.ts — ТОЧНЫЕ числа)
Коды по возрастанию порога (бэк `apps/gamification/services/status.py`):
| code | name (RU) | threshold (поинты) |
|---|---|---|
| guest | Гость города | 0 |
| explorer | Исследователь | 100 |
| navigator | Навигатор города | 500 |
| insider | Инсайдер | 2000 |
| legend | Легенда города | 10000 |
- `deriveStatusFromPoints(points)` — фолбэк когда бэк не прислал status: первый из таблицы (по убыванию threshold) где `points >= threshold`; иначе guest. (Уже портирован в `lib/features/points/status_helpers.dart`.)
- `getNextStatus(code)` — следующий по возрастанию статус (для «до следующего N поинтов»); для legend → null.
- `UserStatus`: `{ code: StatusCode, name:string, threshold:int>=0 }`. status nullable+optional на фронте (старый кеш) → деградация без падений.

### Адаптация под мобайл
- hover нет; строки не кликабельны.
- cursor infinite-query → Riverpod AsyncNotifier (`loadMore`).
- sonner→app_toast: в этих экранах тостов нет (ошибки инлайн-карточками). Unlock-ачивки (AchievementMini) могут приходить в ответе чек-ина — там потенциально app_toast (вне этого спека).
- `formatDistanceToNow ... locale ru` → пакет `timeago`/`intl` с русской локалью.
- PointsBadge pulse-анимация → `AnimatedScale`/`ScaleTransition` 600ms на рост points.

---

## Компоненты-бейджи (shared)

### StatusBadge (`components/brand/status-badge.tsx`)
- Контейнер: `inline-flex items-center gap-1.5 rounded-full font-semibold`. size sm → `h-6 px-2 text-xs`, иконка size-3; md → `h-7 px-3 text-sm`, иконка size-3.5. iconOnly → квадрат (`w-6`/`w-7 justify-center px-0`).
- aria-label/title = `status.name`. Иконка `strokeWidth=2.5`, текст = `status.name` (если не iconOnly).
- Визуалы по StatusCode (иконка + цвет):
| code | icon (lucide) | фон | текст/рамка |
|---|---|---|---|
| guest | Footprints | bg-muted/40 | text-muted-foreground, ring border |
| explorer | Compass | status-explorer @18% (color-mix) | status-explorer (#1AD1D1), inset ring @30% |
| navigator | MapPinned | bg-primary/15 | text-primary, ring-primary/30 |
| insider | Sparkle | status-insider @20% | status-insider (#FFA86D), inset ring @30% |
| legend | Crown | bg-primary (solid) | primary-foreground, shadow-glow-accent |
- → AppColors: statusExplorer (#1AD1D1), statusInsider (#FFA86D), primary, primaryForeground, muted, mutedForeground, border. Радиус full=999.
- Мобайл: color-mix → заранее посчитать alpha-цвета; inset ring → Border внутри (или BoxDecoration border).

### PointsBadge (`components/brand/points-badge.tsx`)
- Контейнер: `inline-flex items-center gap-1.5 rounded-full font-semibold`. size sm → `h-6 px-2 text-xs` (svg size-3); md → `h-7 px-3 text-sm` (svg size-3.5).
- variant: `soft` → `bg-primary/15 text-primary`; `gradient` → `bg-primary text-primary-foreground shadow-glow-accent-center` (solid lime + центр-glow).
- Иконка `Sparkles strokeWidth=2.5`. Текст = `formatPoints(points)`: >=1000 → `{(n/1000).toFixed(1) без ".0"}K` (напр. 1500→«1.5K», 2000→«2K»); иначе число как есть.
- aria-label = `{points} поинтов`.
- animateChange: при росте points — keyframes `points-badge-pulse` scale 1→1.18(40%)→1 за 600ms ease-out (инжектится один раз в `<head>`).
- → AppColors: primary, primaryForeground. shadow-glow-accent-center = 0 0 40px primary/.45. Радиус full=999. Иконка Sparkles → flutter иконка/asset.

---

## Сводные TODO (нерешённое в источнике)
- TODO:проверить параметры `shadow-glow-accent` (для leaderboard isMe и legend StatusBadge) и `shadow-glow-accent-center` (PointsBadge gradient, иконки ачивок) в `../frontend/src/app/globals.css` — в `app_colors.dart` этих теней нет.
- TODO:проверить реальные эндпоинты achievements (каталог + мои) — сейчас в `api.ts` мок, бэка нет.
- TODO:проверить негатив-цвета строки поинтов (`bg-red-500/20` + `text-red-300`) — хардкод вне OKLCH-палитры; решить, добавлять ли токены или унифицировать с destructive.
- TODO:проверить — нужен ли glow вокруг иконки unlocked achievement-card (в spec упомянут, в текущем web-коде НЕ применён).
# 10 — Reviews (отзывы места)

Фича: отзывы места внутри карточки места (PlaceSheet). Создание/редактирование
через диалог, карточка отзыва с рейтингом-звёздами и лайком, удаление своего
отзыва. Статус порта: **НЕ портировано** (`lib/features/reviews/` отсутствует).

Источники (read-only, прочитаны end-to-end):
- `frontend/src/features/reviews/index.ts`
- `frontend/src/features/reviews/api.ts`
- `frontend/src/features/reviews/schemas.ts`
- `frontend/src/features/reviews/query-keys.ts`
- `frontend/src/features/reviews/components/review-card.tsx`
- `frontend/src/features/reviews/components/review-form-dialog.tsx`
- `frontend/src/features/reviews/components/reviews-section.tsx`
- `frontend/src/features/reviews/hooks/use-create-review.ts`
- `frontend/src/features/reviews/hooks/use-delete-review.ts`
- `frontend/src/features/reviews/hooks/use-like-review.ts`
- `frontend/src/features/reviews/hooks/use-place-reviews.ts`
- `frontend/src/features/reviews/hooks/use-update-review.ts`
- Точка входа: `frontend/src/features/map/components/place-sheet.tsx:192` — `<ReviewsSection placeId={place.id} />`

---

## Отзывы места (sheet — секция внутри PlaceSheet)
- Источник: `frontend/src/features/reviews/components/reviews-section.tsx`, `review-card.tsx`
  Цель: `lib/features/reviews/presentation/reviews_section.dart`, `review_card.dart`
- Достижимость: `ReviewsSection` рендерится последней секцией внутри прокручиваемого
  контента PlaceSheet (`place-sheet.tsx:192`), внутри общего `px-4`-контейнера секций
  (`space-y-6 px-4 pb-6 pt-4`). Кнопка «Оставить отзыв» / «Мой отзыв» в шапке секции
  открывает форму. Edit/Delete — только на своём отзыве (`is_mine`). Гард: все
  интеракции (лайк/создание/правка) требуют `accessToken` (`canInteract`); аноним —
  только чтение (бэк отдаёт GET по `IsAuthenticatedOrReadOnly`).

### Структура (сверху вниз)
1. **header** (`flex items-center justify-between`):
   - `h3` «Отзывы» + опционально `(total)` приглушённым цветом, если `total > 0`.
     `text-lg font-semibold`. Счётчик `total` = `data.pages[0].count`.
   - Кнопка (только если `canInteract`): `size="sm"`, иконка `Star` (`size-4`, `mr-1.5`).
     - Если у юзера уже есть отзыв (`myReview = reviews.find(r => r.is_mine)`):
       вариант `secondary`, текст «Мой отзыв», тап → `handleEdit(myReview)`.
     - Иначе: вариант `default` (primary), текст «Оставить отзыв», тап → create.
2. **Список / empty**:
   - Если `reviews.length === 0`: центрированный текст «Пока нет отзывов. Будьте первым.»
     (`py-6 text-center text-sm text-muted-foreground`).
   - Иначе: `space-y-3` колонка из `ReviewCard`.
3. **«Показать ещё»** (только если `hasNextPage`): `Button variant="ghost" w-full`,
   текст «Загрузка...» при `isFetchingNextPage`, иначе «Показать ещё». Тап → `fetchNextPage()`.
   Пагинация ручная (нет авто-инфинит-скролла, нет IntersectionObserver).
4. **ReviewFormDialog** (всегда смонтирован, управляется `formOpen`/`editing`).

Секция-обёртка: `space-y-4`.

### Компоненты

**ReviewCard** (`review-card.tsx`) — `article`, `space-y-3 rounded-2xl border border-border bg-card/40 p-4`:
- **header** (`flex items-start justify-between gap-3`):
  - Слева (`flex items-center gap-3`): аватар `UserAvatar size="sm"` (size-8 = 32px,
    `src=avatar_url`, `name=public_name`; обёрнут в ссылку на `/users/{user.id}`) +
    колонка: имя `public_name` (`text-sm font-medium text-foreground`, ссылка на профиль,
    hover underline) и дата (`text-mono-label text-muted-foreground`).
  - Справа: меню-троеточие `MoreVertical` (`size-4`, `Button variant="ghost" size="icon-sm"`)
    — **только если** `review.is_mine && canInteract`. DropdownMenu (align end) с
    пунктами: «Редактировать» (иконка `Pencil`) → `onEdit(review)`; «Удалить»
    (иконка `Trash2`, класс `text-destructive`) → `onDelete(review)`.
- **рейтинг-звёзды**: `flex items-center gap-0.5`, `aria-label="{rating} из 5"`, 5×`Star`
  (`size-4`); заполненные (`i < rating`) — `fill-yellow-400 text-yellow-400`,
  пустые — `text-muted-foreground/40`.
- **текст** (только если `review.text` непустой): `p`, `whitespace-pre-wrap text-sm
  leading-relaxed text-foreground`.
- **фото** (только если `review.photo_url`): контейнер `relative h-48 w-full overflow-hidden
  rounded-xl`, `Image` с `object-cover`, alt «Фото к отзыву».
- **footer** (`flex items-center gap-2 pt-1`): кнопка лайка `button` —
  `inline-flex items-center gap-1.5 text-sm`, дефолт `text-muted-foreground`
  (hover→foreground), если `is_liked` → `text-red-500`; `disabled` если `!canInteract ||
  likeMut.isPending` (`disabled:opacity-50`). Внутри: `Heart` (`size-4`, при `is_liked`
  → `fill-current`) + счётчик `likes_count` (`tabular-nums`). aria-label
  «Убрать лайк»/«Поставить лайк». Тап → `likeMut.mutate({ id, placeId, isLiked: is_liked })`.

**rating-input** (внутри `review-form-dialog.tsx`, не отдельный компонент): ряд `[1..5]`
кнопок (`flex gap-1`), каждая `button type=button`, `rounded p-1 transition hover:scale-110`,
aria-label «{n} из 5». Внутри `Star size-7`: `n <= rating` → `fill-yellow-400 text-yellow-400`,
иначе `text-muted-foreground/40`. Тап → `form.setValue("rating", n)`.

**submit-кнопка формы**: `Button type=submit`, `disabled = isPending || photoBusy || rating < 1`.
Текст: `isPending` → «Сохранение...», иначе `isEdit` → «Сохранить», иначе «Опубликовать».

### Визуальные токены (CSS → AppColors / px)
- `border-border` → `AppColors.border` (#45474E @45%).
- `bg-card/40` → `AppColors.surface` (#1D1F26) с alpha 0.40.
- `text-foreground` → `AppColors.foreground` (#F4F5F9).
- `text-muted-foreground` → `AppColors.textDim` (#A1A4AC); `text-muted-foreground/40`
  (пустые звёзды) → textDim @40%.
- `text-destructive` (пункт «Удалить») → `AppColors.destructive` (#F4514F).
- `text-red-500` / `fill-current` (лайкнутое сердце) → rose-500 **#F43F5E** (по карте токенов
  liked heart = rose-500; в вебе `red-500`, для мобайла берём rose-500 #F43F5E).
- Звёзды рейтинга: `yellow-400` — **TODO:проверить** точный хекс (нет в карте токенов;
  Tailwind yellow-400 = #FACC15; завести `AppColors.ratingStar`).
- primary-кнопка «Оставить отзыв» → `AppColors.primary` (#B0EE65) / fg #0C1503;
  secondary «Мой отзыв» → `AppColors.surfaceHi` (#2B2E36).
- Радиусы: карточка `rounded-2xl` = 32; фото `rounded-xl` = 24; скелетоны `rounded-2xl` = 32;
  кнопка рейтинга `rounded` (Tailwind base 0.25rem) → ~4px (sm=8 ближайший — TODO:проверить).
- Отступы: карточка `p-4`=16; секция `space-y-4`=16 (вертикальный gap); список `space-y-3`=12;
  карточка `space-y-3`=12; header `gap-3`=12; звёзды `gap-0.5`=2; footer лайк `gap-1.5`=6,
  `pt-1`=4; форма `gap-4`=16, поля `gap-2`=8; рейтинг-инпут `gap-1`=4; фото `h-48`=192.
- Типографика: имя/текст/счётчик `text-sm`=14; заголовок секции `text-lg font-semibold`=18;
  дата `text-mono-label` = Geist Mono + UPPERCASE + letter-spacing .08em (cм. design.md);
  ошибка рейтинга `text-xs`=12. Шрифт Geist.
- Бордеры: карточка 1px solid border-border.
- Тени: нет (карточка плоская на surface/40).

### Состояния
- **loading** (`isLoading`): секция `space-y-3` со скелетонами — `Skeleton h-6 w-32`
  (заголовок) + 2×`Skeleton h-28 w-full rounded-2xl` (карточки). h-6=24, w-32=128, h-28=112.
- **empty** (`reviews.length === 0`, не loading/error): текст «Пока нет отзывов. Будьте первым.»
- **error** (`isError`): текст «Не удалось загрузить отзывы»
  (`py-4 text-center text-sm text-muted-foreground`). Не тост — инлайн.
- **success-тосты** (sonner → app_toast):
  - create: `toast.success("Отзыв опубликован")`
  - update: `toast.success("Отзыв обновлён")`
  - delete: `toast.success("Отзыв удалён")`
- **error-тосты**:
  - мутации (create/update/delete/like): `showError(error)` (общий хелпер `lib/api/show-error`).
  - в форме `handleSubmitError`: если код ошибки `review_exists` → `toast.info("Вы уже
    оставляли отзыв на это место. Найдите его в списке и нажмите «Редактировать».")` + закрыть
    диалог; иначе `toast.error(e.detail)`.
- **like pending**: кнопка лайка disabled (opacity .5) на время `likeMut.isPending`.

### Интеракции и анимации
- Тап «Оставить отзыв» → `setEditing(null); setFormOpen(true)` (create-режим).
- Тап «Мой отзыв» / Edit в меню → `setEditing(review); setFormOpen(true)` (edit-режим).
- Тап «Удалить» → нативный `confirm("Удалить отзыв?")`; при подтверждении
  `deleteMut.mutate(r.id)`. (Мобайл: confirm → диалог подтверждения / нативный AlertDialog.)
- Выбор рейтинга в форме: тап по звезде → setValue; hover-увеличение `hover:scale-110`
  (мобайл: pressed-эффект). Если submit с `rating < 1` → инлайн-ошибка «Поставьте оценку».
- Submit:
  - create → `createMut.mutate({ rating, text, photo_key })`, onSuccess закрыть диалог.
  - update → собирается **частичный patch** только из изменённых полей (rating если ≠ editing.rating,
    text если ≠ editing.text, photo_key если `photoTouched`); если patch пуст → просто закрыть
    диалог без запроса; иначе `updateMut.mutate({ id, input: patch })`, onSuccess закрыть.
- Like: **оптимистичный** (`onMutate` патчит кэш: `is_liked = !isLiked`, `likes_count ±1`),
  на ошибку rollback из снапшота, `onSettled` инвалидирует список (бэк = source of truth).
- Анимации: `transition-colors` на лайке, `transition-transform` на сердце,
  `hover:scale-110` на звёздах формы. Хаптика: в вебе нет → **TODO:проверить** (для мобайла
  можно добавить лёгкую хаптику на like/submit — не из оригинала).

### Данные / API
Базовый клиент: `apiClient` (ky). Пути **без trailing slash**.
- **list**: `GET /api/places/{placeId}/reviews?limit=20[&offset=N]` →
  DRF LimitOffsetPagination `{count, next, previous, results}`. offset берётся из `next`-URL
  (парсинг `searchParams.offset`, fallback regex `/[?&]offset=(\d+)/`). `staleTime: 30_000`.
  Хук `usePlaceReviews(placeId)` (useInfiniteQuery, `enabled: placeId !== null`).
- **create**: `POST /api/places/{placeId}/reviews` body `{rating, text(default ""), photo_key?}`
  → `Review` (201). Хук `useCreateReview(placeId)`. onSuccess инвалидирует
  `reviewsKeys.place(placeId)` **и** `mapKeys.place(placeId)` (сводный рейтинг в карточке места).
- **update**: `PATCH /api/reviews/{reviewId}` body — частичный `{rating?, text?, photo_key?}`,
  at-least-one-required (иначе бэк 400). `photo_key: null` = удалить фото (бэк различает
  «не передан» vs «передан null»). → `Review`. Хук `useUpdateReview(placeId)`. onSuccess
  инвалидирует только `reviewsKeys.place(placeId)`.
- **delete**: `DELETE /api/reviews/{reviewId}` → 204. Хук `useDeleteReview(placeId)`. onSuccess
  инвалидирует `reviewsKeys.place(placeId)` **и** `mapKeys.place(placeId)`.
- **like**: `POST /api/reviews/{reviewId}/like` → `{likes_count, is_liked, result: "created"|"exists"}`.
- **unlike**: `DELETE /api/reviews/{reviewId}/like` → `{likes_count, is_liked}` (без `result`).
  Один хук `useLikeReview()` (без placeId-параметра в конструкторе — placeId передаётся в
  `mutate` vars), выбирает like/unlike по `isLiked`.

**Модели (→ freezed, JsonKey snake_case):**
- `Review`: `id`(string, бэк int→String), `rating`(int 1..5), `text`(string),
  `user`(ReviewUser), `photo_url`(string?|null — пустую строку нормализуем в null),
  `likes_count`(int ≥0), `is_liked`(bool, null→false), `is_mine`(bool),
  `created_at`(string ISO), `updated_at`(string ISO).
- `ReviewUser`: `id`(string), `public_name`(string), `avatar_url`(string, null/undefined→"").
- `ReviewsPage`: `count`(int), `next`(string?), `previous`(string?), `results`(List<Review>).
- `LikeResponse`: `likes_count`(int), `is_liked`(bool), `result`("created"|"exists")? (только POST).
- `CreateReviewInput`: `rating`(int 1..5), `text`(string ≤2000, default ""), `photo_key`(string?).
- `UpdateReviewInput`: `rating?`(1..5), `text?`(≤2000), `photo_key?`(string|null) — ≥1 поле.

**→ Riverpod-провайдеры (замена хуков):**
- `placeReviewsProvider(placeId)` — AsyncNotifier с пагинацией (offset), staleTime-аналог.
- `createReviewProvider(placeId)`, `updateReviewProvider(placeId)`, `deleteReviewProvider(placeId)`,
  `likeReviewProvider` (оптимистик в notifier-е).
- query-keys → семейство провайдеров по placeId; инвалидация create/delete должна
  затрагивать и map place-провайдер (сводный рейтинг). **TODO:проверить** наличие
  `lib/features/map` place-провайдера для инвалидации.

### Бизнес-правила и edge-cases
- **Один отзыв на место от юзера**: бэк отбивает повторный create кодом `409 review_exists`;
  UI: показать toast.info с подсказкой найти свой отзыв и нажать «Редактировать», закрыть диалог.
  В секции это отражено кнопкой «Мой отзыв» вместо «Оставить отзыв» когда `myReview` найден.
- **Редактирование/удаление — только своего** (`is_mine`): меню троеточия и его пункты
  рендерятся только для своего отзыва; бэк дополнительно гардит (owner-only).
- **Аноним**: `canInteract = false` → нет кнопки «Оставить отзыв», нет меню, лайк disabled.
  Чтение разрешено.
- **Диапазон рейтинга**: 1..5 (int). Submit при `rating < 1` блокируется + инлайн-ошибка
  «Поставьте оценку».
- **Длина текста**: max 2000 (`maxLength` + zod `.max(2000)`); min — нет (text может быть пустым,
  default ""). Отзыв валиден с оценкой и без текста.
- **Фото**: опционально; `photo_key` из ImagePicker (presigned upload). При edit
  `photo_key: null` удаляет фото. Submit блокируется пока идёт upload (`isPhotoBusy`:
  фазы compressing/presigning/uploading/confirming/processing).
- **Edit без изменений**: пустой patch → просто закрытие диалога, без запроса.
- **rate-limit**: не отражён в коде клиента → **TODO:проверить** на бэке.

### Адаптация под мобайл
- `Dialog` (review-form-dialog, `z-[60] sm:max-w-md`) → модальный bottom sheet (как остальные
  формы порта). Внутри: рейтинг-инпут (5 звёзд `size-7`≈28), Textarea (rows=4, maxLength 2000,
  placeholder «Что понравилось, что нет...»), ImagePicker («Добавить фото», allow_camera,
  enable_compression, purpose="review"), footer с «Отмена» (ghost) и submit.
  Заголовок «Редактировать отзыв»/«Оставить отзыв», описание «Поделитесь впечатлениями —
  оценка обязательна.»
- `DropdownMenu` троеточия → нижний actions-sheet / PopupMenuButton с пунктами Редактировать/Удалить.
- `confirm("Удалить отзыв?")` → AlertDialog подтверждения.
- hover-состояния (звёзды scale-110, лайк/имя hover) → pressed/ink-эффекты.
- `sonner` toast → `app_toast` (success/info/error варианты).
- `react-query` (useInfiniteQuery + оптимистик like) → Riverpod AsyncNotifier; оптимистик
  лайк реплицировать через локальный патч state + rollback на ошибку + refetch на settle.
- ImagePicker (`features/media/image-picker`, `use-image-upload`) — **TODO:проверить** статус
  порта media-фичи (presigned upload, фазы загрузки) перед портом формы.
- Ссылки на профиль (`/users/{id}`) с аватара/имени → навигация на экран профиля
  (**TODO:проверить** маршрут профиля чужого юзера в роутере мобайла).
---

## Итог

**Поверхности (route + sheet, без под-компонентов): 25**
- Маршруты (route): 18 — `[x]` 4 · `[~]` 9 · `[ ]` 5
- Sheet/модалки: 7 — `[x]` 1 · `[~]` 1 · `[ ]` 5
- **Готово `[x]`: 5 · Частично `[~]`: 10 · Не начато `[ ]`: 10**

Готовые `[x]`: Афиша, Событие, Друзья, Профиль (свой), Мои чек-ины.
Частичные `[~]`: Login, Register, Forgot, Reset, Verify email, Онбординг, Карта, Лента,
История поинтов, AI «Куда пойти».
Не начатые `[ ]`: Профиль пользователя (/users/[id]), Партнёрам, Подписка, Лидерборд,
Достижения, PlaceSheet, Чек-ин (создание), Редактирование профиля, Форма отзыва, Отзывы места.

**Целые фичи без порта:** reviews (полностью), ai (только заглушка sheet), gamification
(leaderboard/achievements; points — только `status_helpers.dart`), media-пайплайн загрузки фото,
PlaceSheet + чек-ин-флоу (ядро map↔checkins).

### Ключевые константы (сверены с кодом)
- `CHECKIN_RADIUS_METERS = 100` (features/map/lib/distance.ts) — гео-гейт чек-ина.
- Медиа: `MAX_UPLOAD_BYTES = 10 МБ`, `MAX_RESIZE_DIMENSION = 2048`, quality 0.85,
  поллинг confirm 1500мс / таймаут 60с, `photo_not_found` retry 800мс; PNG и файлы <1МБ не жмутся.
- Статус-пороги поинтов (status-schema.ts): guest 0 · explorer 100 · navigator 500 ·
  insider 2000 · legend 10000.
- AI `/api/ai/recommend` — обычный POST+JSON (НЕ стриминг); «Думаю…» — фейк-индикатор.
- Чип AI не авто-отправляет — заполняет input (`setInputValue`).

---

## Сводка всех `TODO:проверить`

### Auth
- Отсутствуют `loading.tsx`/`error.tsx` в `app/(auth)/` — проверить границы выше.
- Логотип `logo.tsx`: `rounded-3xl` нет в карте радиусов — уточнить px (32 vs 48); куда мапить (в auth-экранах mobile не используется).
- Login: точная высота UI Button (`button.tsx` не читался); лейбл «С возвращением» (mobile) vs «Вход в Go» (web); порядок блоков (web Google→«или»→форма vs mobile форма→«или»→Google).
- Register: как прокидывается email в роутере mobile (encodeURIComponent → go_router); лейблы 1:1.
- Forgot/Reset: лейблы 1:1; как screen получает `token` и обрабатывает пустой токен.
- Verify email: размеры/радиус/бордеры OTP-слотов (`input-otp.tsx` не читался); токены link-кнопки; **редирект после confirm: web → `/onboarding`, mobile → `/login`** — выровнять; допустим ли single TextField вместо 6 слотов; **таймер resend 60с в mobile ОТСУТСТВУЕТ**; лейблы.
- Onboarding: **step 2 (VibeSelector + ai_context + updatePreferences) и прогресс-бар в mobile ОТСУТСТВУЮТ**; лейблы; есть ли analytics `track('signup_completed')`; детали `vibe-selector.tsx`.
- Logout: нужно ли явно звать `POST /api/auth/logout` с refresh в body; сбрасывается ли кеш Riverpod-провайдеров (аналог `queryClient.clear()`); resetAnalytics.
- Refresh-контракт: **web ответ `/refresh` = `{access, refresh?}` (refresh опционален), mobile `TokenPair.fromJson` требует refresh** — всегда ли бэк отдаёт refresh; реализован ли авто-refresh на 401 single-flight в `api_client.dart`.
- Маппит ли `describeApiError` поле `errors{}` через FIELD_LABELS как web; позиция/стиль тостов top-center.

### Map
- Иконка категории внутри пина НЕ рисуется в `vibe_marker_icon.dart`; `category-icons` не перенесён.
- Реальные данные мест (API `/api/places/`), repository и провайдеры отсутствуют — используется `samplePlaces` (30 точек по спирали).
- URL-состояние `?placeId` / `?vibes` не заменено на Riverpod.
- Не перенесены: AiFab на карте, геокнопка (Crosshair), NavigationControl (zoom +/−), индикатор «Загрузка…», автоцентр на пользователе.
- PlaceSheet целиком, distance-хелпер (haversine/CHECKIN_RADIUS), чек-ин-кнопка — не созданы.
- VibeFilterBar не создан (включая чип «События»).
- Геолокация не реализована (`myLocationEnabled:false`); нужен geo-пакет + fallback на ASTANA_CENTER — какой пакет.
- TabBar: иконка «Лента» `layoutGrid` (mobile) vs `Newspaper` (web); icon size 22 vs 20; лейбл 11 vs 10px; нет `ProfilePointsBubble` (бейдж поинтов).
- `user-location-marker` blue-500 не в токенах.
- Хаптика на мобайле (в вебе отсутствует).
- Чем рендерить карту во Flutter (MapLibre web → ?) — выбрать пакет.

### Feed
- Где стоит auth-гард группы `(app)` и есть ли редирект неавторизованного для «Ленты».
- Нужен ли pull-to-refresh (в оригинале и в `feed_screen.dart` его нет).
- Переходы по тапу на аватар/имя (`/users/{id}`) и место (`/?placeId={id}`) — в `checkin_card.dart` НЕ кликабельны.
- Хаптика на лайк (в вебе нет); допустим ли `ellipsis` для имени/места.
- Текст кнопки ретрая (UI-дополнение mobile).
- Расхождение like: web в `onSettled` инвалидирует `feed/me/all` (рефетч), Flutter — только локальный оптимистик + откат без рефетча.

### Events
- `event-map-marker`: портируется ли в `lib/features/map/**` (в фиче events его нет).
- `useEvents` (карта, bbox + debounce 250) не портирован — относится к map.
- Курсор пагинации: web `buildQuery` шлёт `offset`, но `extractCursor` читает `cursor` из next-URL (расхождение); mobile использует `offset` — что реально отдаёт бэк в `next`.
- Переход по MapPin (`/?placeId={id}`) и на профиль организатора (`/users/{id}`) в mobile не реализованы (текст вместо ссылок).
- Нужна ли нативная Share-кнопка (нет ни в web, ни в mobile).
- `.text-mono-label` в mobile воспроизведён только как `tabularFigures()` — uppercase/letter-spacing/моно не применены.
- Нужен ли RefreshIndicator (pull-refresh отсутствует и там, и там).
- `fetchAttendance` (GET) есть в репо, но не вызывается (состояние из detail) — нужен ли отдельный запрос.

### Friends
- Создать `UserProfile` модель (friends_count, checkins_count, friendship_status вкл. `self`, friendship_id, preferred_vibes) — её нет.
- Добавить в repository `fetchUserProfile(id)` (GET /api/users/{id}) и `updateMe` (PATCH /api/users/me + парсинг avatar_asset_id из R2-URL) — отсутствуют.
- Создать провайдеры `userProfileProvider(id)` (refetchOnMount=always) и `updateMe`-контроллер.
- Создать экран `/users/:id`: парсинг id, гард некорректного id, self-редирект на `/profile`, ProfileHeader + секция вайбов + VibeMatchRing + matchPhrase.
- Создать `ProfileHeader` (градиент getProfileGradient, аватар 96, имя+StatusBadge, bio, статы, PointsBadge, action-слот).
- Создать `profile_edit_sheet.dart` (форма: ImagePicker/имя/био/VibeSelector/ai_context, валидация profileEditSchema, footer Отмена/Сохранить).
- Портировать `vibeMatchPercent` (Jaccard, null при пустом наборе) + VibeMatchRing (CustomPainter, size 72 stroke 7, primary @18%/primary).
- Портировать `getProfileGradient` (0/1/2-вайб логика) в RadialGradient — нет ли уже в lib/features/map.
- Проверить наличие в mobile: StatusBadge, PointsBadge, VibeBadge, VibeSelector, UserAvatar, ImagePicker, app_toast, error.tsx-аналог (Sentry capture).
- Mobile-доработки: pull-refresh на списках, хаптика на мутациях, safe-area под таб-бар.

### Profile
- Партнёрская `/profile/partner` не портирована — кнопка «Go for Business» показывает toast «Скоро». Нужен `partner_screen.dart` (4 PERKS, 2 PLANS «Старт»/«Бизнес», featured-градиент бирюза+лайм).
- `/profile/subscription` не портирована — кнопка «Go Premium» → toast «Скоро». Нужен `subscription_screen.dart` (Premium 990₸ + 5 фич, Free + 3 фичи).
- Ссылки История/Достижения/Рейтинг ведут на toast «Скоро» — целевые экраны не портированы.
- `vibe-badge` standalone-виджетом в mobile отсутствует (есть только `vibe_selector.dart`).
- Проверить `profile_edit_sheet.dart` и `user_avatar.dart` на соответствие (не читались в этом проходе).
- Распределение полей профиля между PATCH `/api/users/me` и PUT `/api/users/me/preferences` (`updateMe` не читался).
- Наличие info-варианта в `app_toast.dart` (web использует `toast.info` с description).
- В оригинале logout БЕЗ подтверждения (клик → сразу выход) — в mobile так же.

### Checkins / Media
- Пакет компрессии для Flutter (кандидат `flutter_image_compress`) — сохранить правила: skip PNG, skip <1МБ, maxDim 2048, quality 0.85.
- Гео-пакет (кандидат `geolocator`) для strict-режима без fallback; highAccuracy/timeout 8с/maximumAge 30с.
- Нужно ли добавить heic/heif в `accept` мобильного picker (iOS отдаёт HEIC).
- Серверный rate-limit на POST /api/checkins/.
- Токен цвета «в радиусе»: web `text-emerald-500`, в `app_colors.dart` emerald нет — добавить или взять success/primary.
- Добавить `createCheckin` в `checkins_repository.dart` + модель create-input (latitude/longitude, place_id как int) — отсутствует.
- Добавить `points_delta` и `unlocked_achievements` в mobile `CheckIn` (web парсит для тостов поинтов/достижений).
- Хаптика на успех чек-ина/лайка (в оригинале нет).
- Портировать place-sheet с кнопкой «Чек-ин» (gate ≤100м) как точку входа.

### AI
- Нужна ли постоянная lime-заливка центральной таб-кнопки (web: idle серый, lime на hover).
- Нужна ли «дистанция» в recommendation-card — в web-источнике её НЕТ.
- Точный токен `--ring` (focus input) и `--input` в app_colors.dart.
- Радиус input/send/карточки: CLAUDE.md `rounded-2xl`=32, web-комментарий предполагал 24 — свериться визуально.
- Требует ли бэк `/api/ai/recommend` auth/preferred_vibes (сервис не читался; клиент шлёт `{query}`).
- Нужен ли гео-контекст на мобиле (web координаты не передаёт).
- Ошибки: inline-алерт (web) vs app_toast.
- Хаптика на открытие/отправку (в источнике нет).
- Enter-submit в мобильном input (web: Enter=submit, Shift+Enter=перенос).

### Gamification
- Параметры `shadow-glow-accent` (leaderboard isMe-строка, legend StatusBadge) и `shadow-glow-accent-center` (PointsBadge, иконки ачивок) — отсутствуют в `app_colors.dart`.
- Реальные эндпоинты achievements (каталог + мои) — в `api.ts` сейчас мок (5 ачивок, `fetchMyAchievements`→`[]`), бэка нет.
- Негатив-цвета строки поинтов (`bg-red-500/20` + `text-red-300`) — хардкод вне OKLCH; число дельты `text-destructive`. Добавить токены или унифицировать с destructive.
- Glow вокруг иконки unlocked achievement-card (в spec упомянут, в web-коде НЕ применён — только `bg-primary/15`).
- Точный limit для `api/users/me/points` (ТЗ «до 50», default решает бэк).

### Reviews
- Точный хекс цвета звёзд рейтинга — `yellow-400` нет в карте токенов (Tailwind #FACC15); завести `AppColors.ratingStar`.
- Радиус кнопки-звезды (`rounded` ≈ 4px; ближайший sm=8).
- Наличие порта media-фичи (image-picker, use-image-upload) — нужна для фото в форме.
- Маршрут `/users/{id}` в роутере mobile — ссылки с аватара/имени в карточке.
- Наличие map place-провайдера для инвалидации сводного рейтинга при create/delete.
- Серверный rate-limit на create/like.
- Хаптика на like/submit (в вебе нет).
