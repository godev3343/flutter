// lib/features/ai/presentation/ai_sheet.dart
//
// Порт ../frontend/src/features/ai/components/ai-chat-sheet.tsx.
// AI «Куда пойти?» — чат-лист: подсказки-чипы (когда пусто) → пузыри запросов
// справа → карточки рекомендаций (RecommendationCard) → индикатор «Думаю…» →
// блок ошибки. Снизу — поле ввода с кнопкой отправки. Стейт в aiController
// (autoDispose: закрытие листа сбрасывает чат, как unmount в вебе).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../application/ai_controller.dart';
import '../data/ai_models.dart';
import 'widgets/recommendation_card.dart';

/// Подсказки-чипы (web SUGGESTION_CHIPS).
const _suggestions = <String>[
  'Тихое место для работы',
  'Куда пойти на свидание',
  'Где послушать живую музыку',
  'Кофейня с быстрым Wi-Fi',
  'Атмосферный бар вечером',
  'Куда сходить в выходные',
];

/// Открывает AI-помощника (центральная кнопка таб-бара).
void showAiSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl2)),
    ),
    builder: (_) => const _AiSheet(),
  );
}

class _AiSheet extends ConsumerStatefulWidget {
  const _AiSheet();

  @override
  ConsumerState<_AiSheet> createState() => _AiSheetState();
}

class _AiSheetState extends ConsumerState<_AiSheet> {
  final _input = TextEditingController();
  final _scroll = ScrollController();

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    _input.clear();
    ref.read(aiControllerProvider.notifier).send(text);
    _scrollToEnd();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chat = ref.watch(aiControllerProvider);
    // Автоскролл при новом сообщении/ответе.
    ref.listen(aiControllerProvider, (_, _) => _scrollToEnd());

    final height = MediaQuery.of(context).size.height * 0.9;
    final keyboard = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: SizedBox(
        height: height,
        child: Column(
          children: [
            const _Header(),
            Expanded(
              child: chat.isEmpty
                  ? _Suggestions(
                      onPick: (text) => _input.text = text,
                    )
                  : ListView(
                      controller: _scroll,
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                      children: [
                        for (final msg in chat.messages) _bubble(msg),
                        if (chat.isPending) const _Thinking(),
                        if (chat.error != null) _ErrorBox(message: chat.error!),
                      ],
                    ),
            ),
            _InputBar(
              controller: _input,
              enabled: !chat.isPending,
              onSubmit: _submit,
            ),
          ],
        ),
      ),
    );
  }

  Widget _bubble(ChatMessage msg) {
    switch (msg) {
      case UserMessage(:final text):
        return Align(
          alignment: Alignment.centerRight,
          child: Container(
            margin: const EdgeInsets.only(bottom: 16, left: 48),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppRadius.xl),
                topRight: Radius.circular(AppRadius.xl),
                bottomLeft: Radius.circular(AppRadius.xl),
                bottomRight: Radius.circular(AppRadius.sm),
              ),
            ),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.primaryForeground,
              ),
            ),
          ),
        );
      case AssistantMessage(:final recommendations):
        if (recommendations.isEmpty) {
          return const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'Ничего подходящего не нашлось. Попробуйте другой запрос.',
              style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
            ),
          );
        }
        return Column(
          children: [
            for (final rec in recommendations) ...[
              RecommendationCard(recommendation: rec),
              const SizedBox(height: 12),
            ],
          ],
        );
    }
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.sparkles, size: 20, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                'AI «Куда пойти?»',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Расскажите чего хочется — подберу 2–3 места под настроение.',
            style: TextStyle(fontSize: 13, color: AppColors.mutedForeground),
          ),
        ],
      ),
    );
  }
}

class _Suggestions extends StatelessWidget {
  const _Suggestions({required this.onPick});

  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.sparkles, size: 16, color: AppColors.primary),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Не знаете что спросить? Попробуйте:',
                  style:
                      TextStyle(fontSize: 14, color: AppColors.mutedForeground),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final text in _suggestions)
                GestureDetector(
                  onTap: () => onPick(text),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceHi.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(AppRadius.full),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      text,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.foreground,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Thinking extends StatelessWidget {
  const _Thinking();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 8),
          Text(
            'Думаю…',
            style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
          ),
        ],
      ),
    );
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.destructive.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.destructive.withValues(alpha: 0.40)),
      ),
      child: Text(
        message,
        style: const TextStyle(fontSize: 14, color: AppColors.destructive),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.enabled,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final bool enabled;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                enabled: enabled,
                minLines: 1,
                maxLines: 5,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSubmit(),
                decoration: const InputDecoration(
                  hintText: 'Атмосферный бар в районе пешком...',
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 44,
              height: 44,
              child: FilledButton(
                onPressed: enabled ? onSubmit : null,
                style: FilledButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                  ),
                ),
                child: const Icon(LucideIcons.send, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
