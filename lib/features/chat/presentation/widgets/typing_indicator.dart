// lib/features/chat/presentation/widgets/typing_indicator.dart
//
// Пузырь «собеседник печатает…»: три точки с волной прозрачности. Слева,
// в стиле чужого сообщения (surface). Показывается, пока peerTyping == true.
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppRadius.lg),
            topRight: Radius.circular(AppRadius.lg),
            bottomLeft: Radius.circular(AppRadius.sm),
            bottomRight: Radius.circular(AppRadius.lg),
          ),
        ),
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [for (var i = 0; i < 3; i++) _dot(i)],
          ),
        ),
      ),
    );
  }

  Widget _dot(int i) {
    // Сдвигаем фазу каждой точки на треть периода — бегущая волна.
    final phase = (_c.value + i / 3) % 1.0;
    final t = (phase < 0.5 ? phase : 1 - phase) * 2; // 0→1→0
    return Padding(
      padding: EdgeInsets.only(right: i == 2 ? 0 : 4),
      child: Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(
          color: AppColors.textDim.withValues(alpha: 0.35 + t * 0.55),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
