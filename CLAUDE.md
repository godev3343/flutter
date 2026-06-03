<!-- CLAUDE.md -->
# Go — Flutter порт

## Что это
Мобильная версия веб-приложения Go (городская соц-карта Астаны: вайбы,
AI-рекомендации, чек-ины, афиша). Переносим 1:1 с Next.js.

ИСТОЧНИКИ ИСТИНЫ (приоритет над домыслами):
1. docs/design.md — дизайн-система (OKLCH-токены, типографика, компоненты).
2. ../web — исходный Next.js-проект (подключён как доп-директория, read-only).
   Экраны: ../web/src/app, фичи: ../web/src/features, компоненты: ../web/src/components.

## Главный приоритет
ВИЗУАЛЬНАЯ ТОЧНОСТЬ 1:1 важнее «как принято во Flutter».
Конфликт идиоматики и визуала → выбираем визуал. Второй приоритет — чистый код.

## Архитектура (feature-first)
lib/core/        — theme, network, router, storage, widgets (общее)
lib/features/<name>/
  data/          — модели (freezed), repository (dio)
  application/   — Riverpod-провайдеры (@riverpod). AsyncNotifier≈react-query, Notifier≈zustand
  presentation/  — экраны и виджеты

## Конвенции
- Стейт: Riverpod 2 с кодогенерацией. setState для серверных данных запрещён.
- HTTP: только core/network/api_client.dart (dio). Прямой http запрещён.
- Модели: freezed + json_serializable, JsonKey для snake_case полей бэка.
- Цвета: ТОЛЬКО core/theme/app_colors.dart. Хардкод Color(0x..) в виджетах запрещён.
- Tailwind→Flutter: rounded-lg=16, xl=24, 2xl=32, full=999; p-4=16 (1 unit=4px); size-12=48.
- Лейблы на русском (как в оригинале), код/имена — английский.
- Каждый новый файл начинается с комментария-пути: // lib/features/...

## Что НЕ делать
- Не вводить get_it/injectable/bloc — DI и стейт на Riverpod.
- Не предлагать GraphQL/микросервисы/абстракции «на будущее».
- Не писать TODO там, где можно дописать решение.
- Не подбирать цвета на глаз — все значения в app_colors.dart.
- Не плодить Container/Padding-матрёшки — повторяй структуру оригинала.
- Не трогать ../web (только чтение).

## Безопасность
- refresh → flutter_secure_storage, access → в памяти (Riverpod).
- Секреты через --dart-define, не хардкод.

## Команды (cwd = mobile)
- Кодоген:  dart run build_runner watch --delete-conflicting-outputs
- Запуск:   flutter run --dart-define-from-file=env/dev.json
- Анализ:   flutter analyze
- Тесты:    flutter test