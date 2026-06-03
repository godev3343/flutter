// lib/features/ai/presentation/ai_sheet.dart
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';

/// Заглушка AI-помощника (центральная кнопка таб-бара открывает этот лист).
void showAiSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _AiSheet(),
  );
}

class _AiSheet extends StatelessWidget {
  const _AiSheet();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(LucideIcons.sparkles, color: AppColors.primary, size: 32),
            const SizedBox(height: 12),
            Text(
              'AI-помощник',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Скоро: персональные рекомендации мест и событий',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMute),
            ),
          ],
        ),
      ),
    );
  }
}
