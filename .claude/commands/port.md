<!-- .claude/commands/port.md -->
---
description: Перенести один экран Next→Flutter полным циклом (порт→ревью→фикс→коммит)
argument-hint: <screen> например feed | friends | profile | events | map
model: opus
---
Перенеси экран "$ARGUMENTS" из ../web в mobile полным конвейером.
НЕ останавливайся для подтверждений между шагами.

1. Найди исходник экрана для "$ARGUMENTS" в ../web/src/app и связанные компоненты/фичи.
2. Если экрану нужны API-данные, для которых ещё нет моделей/репозиториев —
   сначала вызови api-contract-mapper.
3. Вызови flutter-screen-porter: перенести экран в
   lib/features/$ARGUMENTS/presentation/ 1:1 по правилам CLAUDE.md.
4. Вызови design-fidelity-reviewer по результату. Исправь ВСЕ CRITICAL
   (можешь снова дёрнуть портер). WARNING — исправь если дёшево.
5. Вызови dart-reviewer. Исправь Critical.
6. `flutter analyze` — почини ошибки.
7. git add -A && git commit -m "feat(mobile): port $ARGUMENTS screen".

В конце выведи: список файлов, остаточные WARNING/NIT, и точную команду
flutter run чтобы я проверил визуал.