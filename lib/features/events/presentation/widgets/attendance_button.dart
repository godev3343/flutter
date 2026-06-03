// lib/features/events/presentation/widgets/attendance_button.dart
//
// Кнопка «Иду»/«Идёте». Порт ../frontend/src/features/events/components/
// attendance-button.tsx. variant default(лайм) когда идёшь, иначе outline.
// Иконка Check; при ожидании — спиннер. w-full gap-1.5.
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AttendanceButton extends StatelessWidget {
  const AttendanceButton({
    super.key,
    required this.isGoing,
    required this.pending,
    required this.onPressed,
  });

  final bool isGoing;
  final bool pending;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final icon = pending
        ? const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : const Icon(LucideIcons.check, size: 16);
    final label = Text(isGoing ? 'Идёте' : 'Иду');

    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        icon,
        const SizedBox(width: 6), // gap-1.5
        label,
      ],
    );

    // variant default = filled лайм; outline = бордер.
    return isGoing
        ? FilledButton(
            onPressed: pending ? null : onPressed,
            child: child,
          )
        : OutlinedButton(
            onPressed: pending ? null : onPressed,
            child: child,
          );
  }
}
