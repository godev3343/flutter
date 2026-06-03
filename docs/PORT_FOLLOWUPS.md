# PORT_FOLLOWUPS — журнал остаточной мелочи

Журнал того, что НЕ доведено до идеала в основном цикле порта (`docs/PORT_SPEC.md`),
чтобы не тормозить прогон. CRITICAL и ошибки `flutter analyze` сюда НЕ попадают — они чинятся сразу.

Типы:
- **WARNING** — мелкое визуальное отклонение от спеки (design-fidelity-reviewer).
- **NIT** — косметика.
- **BLOCKED** — нет эндпоинта / неясный флоу / зависимость от пропущенной фичи (map). Закоммичено что можно.
- **SPEC-MISMATCH** — PORT_SPEC.md противоречит коду `../frontend`. Доверяем коду, спека починена, факт зафиксирован.
- **TODO** — спека дала «TODO:проверить», принято временное решение.

| # | поверхность | тип | описание | файл:строка | как чинить | статус |
|---|---|---|---|---|---|---|
| 1 | auth (все экраны) | WARNING | Заголовок 26px/w700 вместо `text-2xl/semibold` (24px/600) | auth_scaffold.dart:39-42 | fontSize 24, FontWeight.w600 | [x] |
| 2 | auth (все экраны) | WARNING | Заголовок+подпись выровнены влево, оригинал `text-center` | auth_scaffold.dart:29-35 | центрировать title/subtitle | [x] |
| 3 | register | WARNING | Навигация `go('/login')` несимметрична login `push('/register')` | register_screen.dart:113, login_screen.dart:123 | унифицировать push/go в обе стороны | [x] |
| 4 | register | WARNING | Busy-состояние текстом «Создаём...» vs спиннер в login/verify — определить канон | register_screen.dart:104 | канон=AppSpinner (как login/verify/forgot/reset); busy-текст убран | [x] |
| 5 | register | NIT | Нет верхних границ валидации first_name max(100)/password max(128) | register_screen.dart:77-98 | добавить maxLength-проверки | [x] |
| 6 | register | NIT | Email-валидатор `!contains('@')` грубее zod `.email()` | register_screen.dart:88 | при желании ужесточить regex | [x] |
| 7 | auth (все экраны) | NIT | Лейблы свёрнуты в hintText вместо отдельных `<Label>` над инпутом | register_screen.dart, login_screen.dart | РЕШЕНО: оставлен hint-as-label (единая конвенция всех форм приложения; design.md отсутствует). Кандидат на ревью — см. отчёт | [x] |
| 8 | auth (a11y) | NIT | Подтвердить touch target ≥48 (InputDecorationTheme/minimumSize) | core/theme/app_theme.dart | задать minimumSize кнопок/полей | [x] |
| 9 | verify-email | WARNING | Активный OTP-слот без glow-кольца: web `ring-3 ring-ring/50` (error `ring-destructive/20`), реализован только border-color | verify_email_screen.dart:271 | добавить boxShadow-кольцо primary@50% / destructive@20% | [x] |
| 10 | verify-email | WARNING | Заливка слота непрозрачная `AppColors.surface`, web — translucent `bg-input/30` (border-цвет @ ~13.5%) | verify_email_screen.dart:347 | завести токен/использовать border@низкая прозрачность | [x] |
| 11 | verify-email | WARNING | Success-тост показывается до `context.go('/login')` — проверить визуально, что toastification overlay переживает навигацию | verify_email_screen.dart:92-97 | ПРОВЕРЕНО: toastification рендерит app-level overlay (ToastificationWrapper в корне) — тост переживает context.go(). Изменений не требуется | [x] |
| 12 | verify-email | SPEC-MISMATCH | OTP-слоты 44×52 + radius 16 vs web `size-8`(32)/radius~8 — осознанная touch-адаптация | verify_email_screen.dart:341-363 | оставлено намеренно; зафиксировано | [x] |
| 13 | verify-email | NIT | `autofocus: true` на скрытом TextField поднимает клавиатуру сразу (в web автофокуса OTP нет) | verify_email_screen.dart:296 | при необходимости фокус по тапу | [x] |
| 14 | verify-email | NIT | Склейка строковых литералов `'...через $_resendIn' 'с'` — лучше `${_resendIn}с` | verify_email_screen.dart:195 | косметика | [x] |
| 15 | verify-email | SPEC-MISMATCH | Редирект после confirm: web `/onboarding`, mobile `/login` (после confirm токенов нет, guard всё равно ведёт на /login). Спека чинена. | verify_email_screen.dart:97 | оставлено `/login`; зафиксировано | [x] |
| 16 | reset-password | WARNING | success→`go('/login')` и mount→`go('/forgot-password')` вместо web `router.replace` — system-back возвращает на форму с использованным токеном | reset_password_screen.dart:40,69 | заменить на `context.replace(...)` | [x] |
| 17 | forgot-password | WARNING | Back-ссылка в режиме формы `go('/login')` вместо `pop`/`canPop` (web `<Link>` = push-семантика, на экран приходят через push) | forgot_password_screen.dart:101 | `if(canPop) pop() else go('/login')` | [x] |
| 18 | auth (forgot/reset) | SPEC-MISMATCH | Кнопка loading: спека/web меняют текст («Отправляем...»/«Сохраняем...»), mobile показывает `_Spinner` без текста — конвенция проекта (login/verify так же) | forgot_password_screen.dart:96, reset_password_screen.dart:116 | РЕШЕНО в пользу спиннера; PORT_SPEC обновлён (секции forgot/reset «Состояния») | [x] |
| 19 | forgot-password | NIT | Back-ссылка формы цвет `textMute`, web `text-muted-foreground` = `textDim`/`mutedForeground` | forgot_password_screen.dart:104 | заменить на `AppColors.textDim` | [x] |
| 20 | auth (все) | NIT | Дублирование private `_Spinner` в login/forgot/verify — вынести в core/widgets | login_screen.dart, forgot_password_screen.dart | вынести общий Spinner → core/widgets/app_spinner.dart (AppSpinner) | [x] |
| 21 | reset-password | NIT | Валидация длины по code units, zod `max(128)` — по characters (граница для эмодзи) | reset_password_screen.dart:54-55 | ОСТАВЛЕНО code units: zod `.max(128)` тоже считает по UTF-16 `.length` — текущий код уже 1:1 с фронтом (премиса записи о «characters» неверна) | [x] |
| 22 | onboarding | WARNING | VibeSelector — sm-вариант, web onboarding `size="md"` (px-4 py-3, dot 10, text 14, check 16). Виджет не имеет size-параметра | onboarding_screen.dart:254, vibe_selector.dart | добавить `size` в VibeSelector, передать md | [x] |
| 23 | onboarding | WARNING | Счётчик ai_context по графемам `.characters.length`, а лимит и web — по UTF-16 code units | onboarding_screen.dart:280 | заменить на `.text.length` | [x] |
| 24 | onboarding | NIT | Дубль ограничения длины: `maxLength:500` + `LengthLimitingTextInputFormatter(500)` | onboarding_screen.dart:266,270 | убрать явный formatter | [x] |
| 25 | onboarding | NIT | Loading-кнопка step1 теряет ArrowRight (web всегда рисует стрелку, меняет только текст) | onboarding_screen.dart:227-236 | сохранить иконку при submit | [x] |
| 26 | onboarding | NIT | Ошибка consent показывается тостом, web — инлайн под чекбоксом | onboarding_screen.dart:63-64 | инлайн-текст ошибки | [x] |
| 27 | onboarding | NIT (a11y) | Touch target чекбокса ~20px (<48), лейбл не тапается | onboarding_screen.dart:194-206 | InkWell на всю строку consent | [x] |
| 28 | архитектура | NIT | enum `Vibe` живёт в core/theme/app_colors.dart → data-слой (auth_repository) импортирует theme | auth_repository.dart:10 | вынесен в core/model/vibe.dart; app_colors ре-экспортит для presentation; data-файлы импортируют model напрямую | [x] |
| 29 | onboarding | TODO | `track('signup_completed')` после step1: нет analytics-обёртки (PostHog только setup) — оставлен `// TODO(analytics)` | onboarding_screen.dart (step1 success) | завести thin analytics-обёртку | [ ] |
| 30 | profile-edit | BLOCKED | Аватар: нет `image_picker`/медиа-пайплайна — зона disabled, фото выбрать нельзя | profile_edit_sheet.dart (_AvatarDropZone) | добавить image_picker + media repo (presign→R2→confirm), подключить onChange | [ ] |
| 31 | profile-edit | SPEC-MISMATCH | frontend `schemas.ts`: avatar НЕ шлётся на `PATCH /me` (отдельный upload); спека описывала avatar_asset_id-парсинг. Убран destructive `null`-reset; контракт сверить после медиа | profile_repository.dart:34-41 | сверить avatar-контракт mobile↔бэк после пайплайна; спека чинена | [x] |
| 32 | profile-edit | WARNING | Opacity аватар-зоны 0.60 (не из токенов; web 0.80 только при busy) | profile_edit_sheet.dart:308 | 0.80 (= web opacity-80 у ImagePicker busy) | [x] |
| 33 | profile-edit | NIT | Footer-кнопки горизонтально 50/50 vs web mobile `flex-col-reverse` («Сохранить» сверху) | profile_edit_sheet.dart:273 | ПРИНЯТО: 50/50 вместо flex-col-reverse — mobile-адаптация (кандидат на ревью) | [x] |
| 34 | profile-edit | NIT | Пустое состояние аватар-зоны: инициалы (UserAvatar) вместо web Upload-иконки+текста | profile_edit_sheet.dart:300-327 | ПРИНЯТО: инициалы вместо Upload-иконки — упрощение, привязано к BLOCKED #30 | [x] |
| 35 | profile-edit | NIT (a11y) | Footer-кнопки без явного minimumSize≥48; «Назад» shrinkWrap <48 | profile_edit_sheet.dart | футер наследует Size.fromHeight(52) из app_theme (≥48); back-link → tapTargetSize padded | [x] |
| 36 | my-checkins | SPEC-MISMATCH | Спека-индекс классифицировала как sheet; фактически web рендерит MyCheckinsList инлайн-секцией на /profile («История чек-инов»); mobile так же. Индекс чинен | docs/PORT_SPEC.md #46 | — | [x] |
| 37 | mono-label (app-wide) | BLOCKED | Geist Mono НЕ подключён (в assets/fonts только Geist sans). `.text-mono-label` через generic `'monospace'` (платформенный mono, не Geist Mono) | user_profile_screen.dart:198, pubspec.yaml fonts | добавить Geist Mono ttf + family + общий mono-TextStyle, применить во всех mono-метках | [ ] |
| 38 | users/[id] | WARNING | mono-label fontSize 12/ls0.96, но web `.text-mono-label` без `text-xs` → наследует ~16px (ls 1.28) | user_profile_screen.dart:200 | приведено к 16px/ls1.28 (наследуемый размер) | [x] |
| 39 | users/[id] | WARNING | loading-скелетон упрощён (один h-48) vs `loading.tsx` (h-48 + h-10 + 2×h-24) | user_profile_screen.dart:278 | повторить состав loading.tsx | [x] |
| 40 | users/[id] | NIT | error: py 48 vs web 64; touch-таргеты кнопок 44<48; `text-white` vs `AppColors.foreground` | user_profile_screen.dart:302,311,328,337 | py64, minimumSize 48 (заголовок оставлен AppColors.foreground — палитра, как #52) | [x] |
| 41 | events detail | BLOCKED | Место (MapPin) — ссылка `/?placeId` не реализована (зависит от map/place-sheet, пропущено). Организатор → `/users/:id` теперь подключён | event_detail_screen.dart (place block) | подключить после порта map/place-sheet | [ ] |
| 42 | reviews | BLOCKED | Выбор фото в форме отзыва — нет media/ImagePicker-пайплайна; поле опущено. Показ существующего photo_url работает (Image.network) | review_form_sheet.dart | добавить media-пайплайн (presign→R2), вернуть ImagePicker + sentinel photo_key | [ ] |
| 43 | reviews | BLOCKED | `ReviewsSection` не встроена ни в один экран — её хост PlaceSheet (фича map) пропущен; виджет готов к встройке. + TODO(map) инвалидация сводного рейтинга места при create/delete | reviews_controllers.dart:165,182; reviews_section.dart | встроить в place-sheet после порта map | [ ] |
| 44 | reviews | WARNING | Дата отзыва через generic `'monospace'` (Geist Mono не подключён) — см. #37 (app-wide) | review_card.dart:134 | см. #37 | [ ] |
| 45 | reviews | NIT (a11y) | «Показать ещё» minimumSize 44<48; header-кнопка (sm) <48 | reviews_section.dart:159,195 | «Показать ещё» 48; header-кнопка tapTargetSize padded (≥48, sm-визуал) | [x] |
| 46 | reviews | NIT | Лайк-кнопка без pressed/ink-отклика (web hover→foreground); звёзды формы pressed есть | review_card.dart:274 | pressed-scale на лайк (как _StarButton) | [x] |
| 47 | reviews/icons | NIT | Заливка звезды/сердца передана цветом (lucide_icons_flutter — outline-only, нет filled-глифов) — как в checkin_card | review_card.dart, rating_input.dart | ПРИНЯТО: lucide outline-only, заполнение цветом (как checkin_card); filled-глифы только с SVG-набором | [x] |
| 48 | points | WARNING | PointsBadge в шапке — soft-вариант, web `variant=gradient` (solid lime + `shadow-glow-accent-center`). Виджет не имеет variant — самый заметный визуальный регресс | points_history_screen.dart:117, points_badge.dart:72-75 | добавлен enum PointsBadgeVariant{soft,gradient}; шапка points → gradient (bg primary, fg primaryForeground, glow primary@45% blur40) | [x] |
| 49 | gamification | WARNING | Load-more «залипает» после ошибки сети: кнопка зовёт `loadMore()` (ранний выход при hasLoadMoreError), `retryLoadMore()` не подключён + нет UI ошибки догрузки | leaderboard_screen.dart, points_history_screen.dart | кнопка при hasLoadMoreError → retryLoadMore() + текст ошибки | [x] |
| 50 | leaderboard/achievements | WARNING | Нет ограничения `max-w-2xl` (Center+ConstrainedBox 672) — на планшете растянется; непоследовательно с points | leaderboard_screen.dart:47, achievements_screen.dart:40 | обёрнуто в Center+ConstrainedBox(672) | [x] |
| 51 | leaderboard | WARNING | `friends`-лидерборд не гейтится по auth в провайдере (полагается на router-guard) | leaderboard_controllers.dart:54 | auth-gate friends в build() (как points/achievements) | [x] |
| 52 | points | TODO | Негатив-круг строки унифицирован на `destructive@20%` (web `bg-red-500/20`+`text-red-300` — хардкод вне палитры). Решено в пользу палитры; спека-TODO закрыт | points_row.dart:29,46 | принято; при желании завести red-токены | [x] |
| 53 | leaderboard | NIT | Glow isMe (`shadow-glow-accent`) — интерпретация (точные параметры не из токена): primary@35% blur30 offset(0,12) | leaderboard_row.dart:69 | ПРИНЯТО: интерпретация glow (primary@35% blur30 offset(0,12)); design.md отсутствует для сверки | [x] |
| 54 | gamification | NIT | `strokeWidth` lucide-иконок не применяется (Check=3, reason=2.25) — lucide_icons_flutter глиф-шрифт | achievement_card.dart:83, points_row.dart | ПРИНЯТО: lucide_icons_flutter — glyph-шрифт, strokeWidth не применяется (inherent); SVG-набор при необходимости | [x] |
| 55 | gamification | NIT | `copyWith(nextOffset/nextCursor: null)` не сбрасывает в null (freezed-style `?? this`) — латентный footgun, сейчас не стреляет | leaderboard_controllers.dart:34, points_controller.dart:32 | sentinel _noChange в copyWith (зануляет nextOffset/nextCursor корректно) | [x] |
| 56 | partner/subscription | NIT | mono-лейблы («тарифы»/«/ мес»/«free») цвет `textMute`, web наследует foreground (ярче); размер 12 vs наследуемый — конвенция порта (см. #37/#38) | partner_screen.dart:122,192, subscription_screen.dart:280 | при ревизии mono-стиля учесть цвет/размер | [ ] |
| 57 | partner | NIT | Перки/тарифы всегда 1 колонка (web `sm:grid-cols-2` на широких) — мобильная адаптация в пределах max-w-2xl | partner_screen.dart:109 | при таргете планшета — 2 колонки | [ ] |
