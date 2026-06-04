// lib/features/chat/presentation/chats_screen.dart
//
// Список личных переписок /chats. Шапка «Сообщения» с кнопкой назад, ниже —
// строки чатов (ConversationTile), разделённые тонкими бордерами. Состояния:
// loading → скелетоны, error → текст destructive, empty → подсказка.
// Экран вне таб-шелла (полноэкранный, как мессенджер) — тап по строке пушит тред.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../application/chat_controllers.dart';
import 'widgets/conversation_tile.dart';

class ChatsScreen extends ConsumerWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(conversationsControllerProvider);
    final myId = ref.watch(currentUserIdProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Сообщения',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      body: async.when(
        loading: () => const _ListSkeleton(),
        error: (_, _) => const _CenteredText(
          'Не удалось загрузить переписки.',
          color: AppColors.destructive,
        ),
        data: (items) {
          if (items.isEmpty) {
            return const _CenteredText(
              'Здесь появятся переписки с друзьями.',
              color: AppColors.mutedForeground,
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 4),
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(
              height: 1,
              thickness: 1,
              indent: 80, // под левый край текста (16 + 52 + 12)
              color: AppColors.border,
            ),
            itemBuilder: (context, i) {
              final c = items[i];
              return ConversationTile(
                conversation: c,
                myId: myId,
                onTap: () => context.push('/chats/${c.id}'),
              );
            },
          );
        },
      ),
    );
  }
}

class _CenteredText extends StatelessWidget {
  const _CenteredText(this.text, {required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: color),
          ),
        ),
      );
}

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 4),
      children: List.generate(
        6,
        (_) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: AppColors.surfaceHi,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 14,
                      width: 140,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceHi,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 12,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceHi,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
