// lib/features/chat/presentation/chat_screen.dart
//
// Тред переписки /chats/:id. Шапка: назад + аватар с онлайн-точкой + имя и
// строка статуса («печатает…» / «в сети» / «не в сети»). Лента пузырей
// (reverse, новые снизу) с индикатором печати; снизу — ChatComposer.
// Данные собеседника берём из уже загруженного списка чатов, сообщения — из
// ChatThreadController(id).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/brand/user_avatar.dart';
import '../application/chat_controllers.dart';
import '../data/chat_models.dart';
import 'widgets/chat_composer.dart';
import 'widgets/message_bubble.dart';
import 'widgets/typing_indicator.dart';

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key, required this.conversationId});

  final String conversationId;

  /// Собеседник из уже загруженного списка чатов (null, пока список грузится).
  ChatParticipant? _peerOf(List<Conversation>? conversations) {
    if (conversations == null) return null;
    for (final c in conversations) {
      if (c.id == conversationId) return c.peer;
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myId = ref.watch(currentUserIdProvider);
    final thread = ref.watch(chatThreadControllerProvider(conversationId));
    final peer = _peerOf(ref.watch(conversationsControllerProvider).valueOrNull);

    final peerTyping = thread.valueOrNull?.peerTyping ?? false;

    return Scaffold(
      appBar: _ChatAppBar(peer: peer, typing: peerTyping),
      body: Column(
        children: [
          Expanded(
            child: thread.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (_, _) => const Center(
                child: Text(
                  'Не удалось загрузить переписку.',
                  style: TextStyle(fontSize: 14, color: AppColors.destructive),
                ),
              ),
              data: (state) => _MessageList(
                messages: state.messages,
                peerTyping: state.peerTyping,
                myId: myId,
              ),
            ),
          ),
          ChatComposer(
            onSend: (text) => ref
                .read(chatThreadControllerProvider(conversationId).notifier)
                .send(text),
            onTyping: () => ref
                .read(chatThreadControllerProvider(conversationId).notifier)
                .notifyTyping(),
          ),
        ],
      ),
    );
  }
}

/// Лента сообщений. reverse:true — новые снизу, прокрутка липнет к низу при
/// поступлении сообщений/появлении индикатора печати.
class _MessageList extends StatelessWidget {
  const _MessageList({
    required this.messages,
    required this.peerTyping,
    required this.myId,
  });

  final List<ChatMessage> messages;
  final bool peerTyping;
  final int myId;

  @override
  Widget build(BuildContext context) {
    // Виджеты в порядке отображения (старые → новые), индикатор печати в конце;
    // для reverse:true разворачиваем — последний элемент окажется внизу.
    final items = <Widget>[
      for (final m in messages)
        MessageBubble(message: m, mine: m.senderId == myId),
      if (peerTyping) const TypingIndicator(),
    ];

    return ListView(
      reverse: true,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      children: items.reversed.toList(growable: false),
    );
  }
}

/// Шапка треда: назад · аватар(с presence) · имя + строка статуса.
class _ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ChatAppBar({required this.peer, required this.typing});

  final ChatParticipant? peer;
  final bool typing;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  String get _statusLine {
    if (peer == null) return '';
    if (typing) return 'печатает…';
    return peer!.isOnline ? 'в сети' : 'не в сети';
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => context.pop(),
      ),
      title: Row(
        children: [
          _AvatarWithPresence(
            src: peer?.avatarUrl ?? '',
            name: peer?.displayName ?? '',
            online: peer?.isOnline ?? false,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  peer?.displayName ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.foreground,
                  ),
                ),
                if (_statusLine.isNotEmpty)
                  Text(
                    _statusLine,
                    style: TextStyle(
                      fontSize: 12,
                      color: typing
                          ? AppColors.primary
                          : (peer?.isOnline ?? false)
                              ? AppColors.primary
                              : AppColors.textMute,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Маленький аватар 36px с онлайн-точкой для шапки треда.
class _AvatarWithPresence extends StatelessWidget {
  const _AvatarWithPresence({
    required this.src,
    required this.name,
    required this.online,
  });

  final String src;
  final String name;
  final bool online;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          UserAvatar(src: src, name: name, size: 36),
          if (online)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
