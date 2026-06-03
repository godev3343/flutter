// lib/features/reviews/presentation/widgets/rating_input.dart
//
// Порт рейтинг-инпута из ../frontend/src/features/reviews/components/
// review-form-dialog.tsx (блок [1..5] кнопок-звёзд).
// Ряд из 5 кнопок (gap-1=4); Star size-7=28. n<=rating → fill ratingStar,
// иначе textDim@40%. Тап → onChanged(n). hover:scale-110 в вебе → pressed-эффект
// (масштаб при нажатии). aria-label «{n} из 5» → Semantics.
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';

class RatingInput extends StatelessWidget {
  const RatingInput({super.key, required this.rating, required this.onChanged});

  /// Текущая оценка (0 = не выбрана).
  final int rating;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var n = 1; n <= 5; n++) ...[
          if (n > 1) const SizedBox(width: 4), // gap-1
          _StarButton(
            value: n,
            filled: n <= rating,
            onTap: () => onChanged(n),
          ),
        ],
      ],
    );
  }
}

/// Одна кнопка-звезда с pressed-эффектом (scale) вместо веб-hover:scale-110.
class _StarButton extends StatefulWidget {
  const _StarButton({
    required this.value,
    required this.filled,
    required this.onTap,
  });

  final int value;
  final bool filled;
  final VoidCallback onTap;

  @override
  State<_StarButton> createState() => _StarButtonState();
}

class _StarButtonState extends State<_StarButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${widget.value} из 5',
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: _pressed ? 1.1 : 1.0,
          duration: const Duration(milliseconds: 120),
          child: Padding(
            padding: const EdgeInsets.all(4), // p-1
            // Lucide — outline-шрифт (нет filled-глифа), заполнение передаём
            // цветом, как лайк-сердце в checkin_card (rose vs foreground).
            child: Icon(
              LucideIcons.star,
              size: 28, // size-7
              color: widget.filled
                  ? AppColors.ratingStar
                  : AppColors.textDim.withValues(alpha: 0.40),
            ),
          ),
        ),
      ),
    );
  }
}
