// lib/core/widgets/brand/vibe_selector.dart
//
// Порт ../frontend/src/components/brand/vibe-selector.tsx (size="sm").
// Сетка из 7 vibe-чипов с мульти-выбором (toggle), max=5.
//   Активный: bg vibe@22%, border vibe@60%, text vibe, чек-иконка справа.
//   Неактивный: bg surface, border, text-dim.
//   При достижении max неактивные чипы disabled (opacity 40).
// Чип: rounded-full, px-3 py-2 (sm), цветная точка h-2 w-2 слева.
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';

class VibeSelector extends StatelessWidget {
  const VibeSelector({
    super.key,
    required this.value,
    required this.onChanged,
    this.max = 5,
  });

  final List<Vibe> value;
  final ValueChanged<List<Vibe>> onChanged;
  final int max;

  void _toggle(Vibe v) {
    if (value.contains(v)) {
      onChanged(value.where((x) => x != v).toList());
    } else if (value.length < max) {
      onChanged([...value, v]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final atLimit = value.length >= max;

    // grid-cols-2, gap-2 (8) — раскладываем 7 чипов по два в ряд.
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: Vibe.values.map((v) {
        final isActive = value.contains(v);
        final isDisabled = !isActive && atLimit;

        final bg = isActive
            ? Color.alphaBlend(
                v.color.withValues(alpha: 0.22), AppColors.background)
            : AppColors.surface;
        final borderColor = isActive
            ? v.color.withValues(alpha: 0.60)
            : AppColors.border;
        final fg = isActive ? v.color : AppColors.textDim;

        // 2 колонки: ширина = (доступная - gap) / 2.
        final itemWidth =
            (MediaQuery.of(context).size.width - 16 * 2 - 8) / 2 - 0.001;

        return Opacity(
          opacity: isDisabled ? 0.40 : 1,
          child: SizedBox(
            width: itemWidth.clamp(120.0, 400.0),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.full),
                onTap: isDisabled ? null : () => _toggle(v),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ), // px-3 py-2
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    children: [
                      // Цветная точка vibe полной насыщенности (h-2 w-2).
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: v.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8), // gap-2
                      Expanded(
                        child: Text(
                          v.label,
                          style: TextStyle(
                            color: fg,
                            fontWeight: FontWeight.w500,
                            fontSize: 12, // text-xs
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isActive)
                        Icon(LucideIcons.check, size: 12, color: fg),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
