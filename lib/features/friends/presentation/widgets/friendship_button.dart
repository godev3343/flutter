// lib/features/friends/presentation/widgets/friendship_button.dart
//
// Порт ../frontend/src/features/friends/components/friendship-button.tsx.
// Кнопка действия по статусу дружбы. size:
//   default — крупная с полным лейблом + иконкой (для отдельного профиля);
//   sm — компактная для inline в UserCard (поиск, списки).
// none → «Добавить»; pending_outgoing → «Отменить»; pending_incoming →
// «Принять»(+«Отклонить» в default); friends → «Удалить» (с подтверждением).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/widgets/app_toast.dart';
import '../../application/friends_controllers.dart';
import '../../data/friends_models.dart';

enum FriendshipButtonSize { defaultSize, sm }

class FriendshipButton extends ConsumerStatefulWidget {
  const FriendshipButton({
    super.key,
    required this.userId,
    required this.status,
    this.friendshipId,
    this.size = FriendshipButtonSize.defaultSize,
  });

  final int userId;
  final FriendshipStatus status;
  final int? friendshipId;
  final FriendshipButtonSize size;

  @override
  ConsumerState<FriendshipButton> createState() => _FriendshipButtonState();
}

class _FriendshipButtonState extends ConsumerState<FriendshipButton> {
  bool _pending = false;

  bool get _isCompact => widget.size == FriendshipButtonSize.sm;

  FriendsActions get _actions => ref.read(friendsActionsProvider.notifier);

  Future<void> _run(Future<void> Function() op) async {
    if (_pending) return;
    setState(() => _pending = true);
    try {
      await op();
    } catch (_) {
      if (mounted) showErrorToast(context, 'Что-то пошло не так');
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  Future<void> _confirmRemove() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Удалить из друзей?'),
        content: const Text('Заявку можно будет отправить заново в любой момент.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );
    if (ok != true || _pending) return;
    setState(() => _pending = true);
    try {
      await _actions.remove(widget.userId);
      if (mounted) showSuccessToast(context, 'Удалён из друзей');
    } catch (_) {
      if (mounted) showErrorToast(context, 'Что-то пошло не так');
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Бэк не кладёт friendship_id в выдачу поиска — добираем его из списков
    // incoming/outgoing (порт useFriendshipIdLookup). Нужен только для заявок.
    final friendshipId = widget.friendshipId ??
        ((widget.status == FriendshipStatus.pendingOutgoing ||
                widget.status == FriendshipStatus.pendingIncoming)
            ? ref.watch(friendshipIdLookupProvider(widget.userId))
            : null);

    switch (widget.status) {
      case FriendshipStatus.self:
        return const SizedBox.shrink();

      case FriendshipStatus.none:
        return _filled(
          icon: LucideIcons.userPlus,
          label: _isCompact ? 'Добавить' : 'Добавить в друзья',
          onPressed: () => _run(() async {
            await _actions.send(widget.userId);
            if (context.mounted) showSuccessToast(context, 'Заявка отправлена');
          }),
        );

      case FriendshipStatus.pendingOutgoing:
        return _outlined(
          icon: LucideIcons.x,
          label: _isCompact ? 'Отменить' : 'Отменить заявку',
          onPressed: friendshipId == null
              ? null
              : () => _run(() => _actions.cancel(
                    requestId: friendshipId,
                    userId: widget.userId,
                  )),
        );

      case FriendshipStatus.pendingIncoming:
        final id = friendshipId;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _filled(
              icon: LucideIcons.check,
              label: 'Принять',
              onPressed: id == null
                  ? null
                  : () => _run(() async {
                        await _actions.accept(requestId: id, userId: widget.userId);
                        if (context.mounted) {
                          showSuccessToast(context, 'Теперь вы друзья');
                        }
                      }),
            ),
            if (!_isCompact) ...[
              const SizedBox(width: 8), // gap-2
              _outlined(
                label: 'Отклонить',
                onPressed: id == null
                    ? null
                    : () => _run(() => _actions.decline(
                          requestId: id,
                          userId: widget.userId,
                        )),
              ),
            ],
          ],
        );

      case FriendshipStatus.friends:
        return _outlined(
          icon: LucideIcons.userMinus,
          label: _isCompact ? 'Удалить' : 'Удалить из друзей',
          onPressed: _confirmRemove,
        );
    }
  }

  // --- helpers: sm → h-9 px-4 gap-1.5; default → h-12 px-6 gap-2 -------------

  Widget _filled({IconData? icon, required String label, VoidCallback? onPressed}) {
    final showIcon = !_isCompact && icon != null;
    final child = _label(label, icon: showIcon ? icon : null);
    return FilledButton(
      onPressed: _pending ? null : onPressed,
      style: FilledButton.styleFrom(
        minimumSize: _minSize,
        padding: _padding,
        shape: _shape,
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      child: child,
    );
  }

  Widget _outlined({IconData? icon, required String label, VoidCallback? onPressed}) {
    final showIcon = !_isCompact && icon != null;
    final child = _label(label, icon: showIcon ? icon : null);
    return OutlinedButton(
      onPressed: _pending ? null : onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: _minSize,
        padding: _padding,
        shape: _shape,
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      child: child,
    );
  }

  Widget _label(String text, {IconData? icon}) {
    if (icon == null) return Text(text);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16), // h-4 w-4
        const SizedBox(width: 8), // mr-2
        Text(text),
      ],
    );
  }

  Size get _minSize => _isCompact ? const Size(0, 36) : const Size(0, 48); // h-9 / h-12

  EdgeInsets get _padding => _isCompact
      ? const EdgeInsets.symmetric(horizontal: 16) // px-4
      : const EdgeInsets.symmetric(horizontal: 24); // px-6

  RoundedRectangleBorder get _shape =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)); // rounded-lg
}
