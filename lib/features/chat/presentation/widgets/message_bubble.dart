// lib/features/chat/presentation/widgets/message_bubble.dart
//
// Пузырь сообщения. Своё — primary (лайм) справа, чужое — surface слева.
// rounded-2xl (24) с «прижатым» углом со стороны отправителя. Под текстом —
// время, у своих ещё тики статуса (sending=часы, sent=✓, delivered/read=✓✓,
// read красит тики в primary-зелёный, failed=! destructive).
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/chat_models.dart';
import '../chat_time.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message, required this.mine});

  final ChatMessage message;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final bg = mine ? AppColors.primary : AppColors.surface;
    final fg = mine ? AppColors.primaryForeground : AppColors.foreground;
    // Время/тики: на лайме приглушаем foreground, на surface — textDim.
    final metaColor = mine
        ? AppColors.primaryForeground.withValues(alpha: 0.55)
        : AppColors.textDim;

    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 2), // плотная лента
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(AppRadius.lg),
            topRight: const Radius.circular(AppRadius.lg),
            bottomLeft: Radius.circular(mine ? AppRadius.lg : AppRadius.sm),
            bottomRight: Radius.circular(mine ? AppRadius.sm : AppRadius.lg),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message.text,
              style: TextStyle(fontSize: 15, height: 1.3, color: fg),
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  chatClock(message.createdAt),
                  style: TextStyle(fontSize: 11, color: metaColor),
                ),
                if (mine) ...[
                  const SizedBox(width: 4),
                  _StatusTicks(status: message.status, base: metaColor),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Иконка статуса доставки справа от времени (только у своих сообщений).
class _StatusTicks extends StatelessWidget {
  const _StatusTicks({required this.status, required this.base});

  final MessageStatus status;
  final Color base;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case MessageStatus.sending:
        return Icon(LucideIcons.clock, size: 12, color: base);
      case MessageStatus.sent:
        return Icon(LucideIcons.check, size: 13, color: base);
      case MessageStatus.delivered:
        return Icon(LucideIcons.checkCheck, size: 13, color: base);
      case MessageStatus.read:
        // Прочитано — тики подсвечены (на лайме foreground, на surface primary).
        return const Icon(LucideIcons.checkCheck,
            size: 13, color: AppColors.primaryForeground);
      case MessageStatus.failed:
        return const Icon(LucideIcons.circleAlert,
            size: 13, color: AppColors.destructive);
    }
  }
}
