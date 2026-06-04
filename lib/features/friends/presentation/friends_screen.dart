// lib/features/friends/presentation/friends_screen.dart
//
// Порт ../frontend/src/app/(app)/friends/page.tsx.
// container max-w-3xl space-y-6 p-4:
//   h1 «Друзья» (text-3xl font-bold);
//   SearchUsersPanel;
//   Tabs (grid cols-3): Друзья / Входящие / Исходящие — с count-бейджами.
//     friends   → UserCard + FriendshipButton(status friends, sm) → Удалить;
//     incoming  → UserCard + Принять(Check)/Отклонить(X) кнопки;
//     outgoing  → UserCard + Отменить.
// Инфинит-догрузка активной вкладки по скроллу (rootMargin 200px).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../application/friends_controllers.dart';
import '../data/friends_models.dart';
import 'widgets/friends_list.dart';
import 'widgets/friendship_button.dart';
import 'widgets/search_users_panel.dart';

class FriendsScreen extends ConsumerStatefulWidget {
  const FriendsScreen({super.key});

  @override
  ConsumerState<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends ConsumerState<FriendsScreen> {
  final _scroll = ScrollController();
  int _tab = 0; // 0 friends, 1 incoming, 2 outgoing

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  // rootMargin 200px из IntersectionObserver → префетч за 200px до конца.
  void _onScroll() {
    if (_scroll.position.pixels < _scroll.position.maxScrollExtent - 200) return;
    switch (_tab) {
      case 0:
        ref.read(friendsListControllerProvider.notifier).fetchNext();
      case 1:
        ref.read(incomingRequestsControllerProvider.notifier).fetchNext();
      case 2:
        ref.read(outgoingRequestsControllerProvider.notifier).fetchNext();
    }
  }

  int _countOf(AsyncValue<FriendsListState> v) => v.valueOrNull?.items.length ?? 0;

  @override
  Widget build(BuildContext context) {
    final friends = ref.watch(friendsListControllerProvider);
    final incoming = ref.watch(incomingRequestsControllerProvider);
    final outgoing = ref.watch(outgoingRequestsControllerProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          controller: _scroll,
          // container max-w-3xl mx-auto p-4 (+ нижний отступ под таб-бар)
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          children: [
            const _Heading(),
            const SizedBox(height: 24), // space-y-6
            const SearchUsersPanel(),
            const SizedBox(height: 24), // space-y-6
            _TabBar(
              current: _tab,
              counts: [_countOf(friends), _countOf(incoming), _countOf(outgoing)],
              onChanged: (i) => setState(() => _tab = i),
            ),
            const SizedBox(height: 16), // mt-4
            IndexedStack(
              index: _tab,
              children: [
                FriendsList(
                  state: friends,
                  emptyText:
                      'У вас пока нет друзей. Найдите кого-нибудь через поиск выше.',
                  actionBuilder: (item) => FriendshipButton(
                    userId: item.user.id,
                    status: FriendshipStatus.friends,
                    friendshipId: item.id,
                    size: FriendshipButtonSize.sm,
                  ),
                ),
                FriendsList(
                  state: incoming,
                  emptyText: 'Нет входящих заявок.',
                  actionBuilder: (item) => _IncomingActions(item: item),
                ),
                FriendsList(
                  state: outgoing,
                  emptyText: 'Нет отправленных заявок.',
                  actionBuilder: (item) => _CancelAction(item: item),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Заголовок «Друзья» + ghost-кнопка перехода к сообщениям (MessageCircle).
class _Heading extends StatelessWidget {
  const _Heading();

  @override
  Widget build(BuildContext context) => Row(
        children: [
          const Expanded(
            child: Text(
              'Друзья',
              style: TextStyle(
                fontSize: 30, // text-3xl
                fontWeight: FontWeight.bold,
                height: 1.05, // leading-[1.05]
                color: AppColors.foreground,
              ),
            ),
          ),
          IconButton(
            onPressed: () => context.push('/chats'),
            icon: const Icon(LucideIcons.messageCircle, size: 24),
            color: AppColors.foreground,
            tooltip: 'Сообщения',
          ),
        ],
      );
}

/// Принять (Check, filled) / Отклонить (X, outline) — inline в карточке incoming.
/// В оригинале это сырые <Button size="sm"> с иконкой h-4 w-4, без лейбла.
class _IncomingActions extends ConsumerStatefulWidget {
  const _IncomingActions({required this.item});
  final Friendship item;

  @override
  ConsumerState<_IncomingActions> createState() => _IncomingActionsState();
}

class _IncomingActionsState extends ConsumerState<_IncomingActions> {
  bool _pending = false;

  Future<void> _run(Future<void> Function(FriendsActions a) op) async {
    if (_pending) return;
    setState(() => _pending = true);
    try {
      await op(ref.read(friendsActionsProvider.notifier));
    } catch (_) {
      if (mounted) showErrorToast(context, 'Что-то пошло не так');
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _IconBtn(
          icon: LucideIcons.check,
          filled: true,
          onPressed: _pending
              ? null
              : () => _run((a) async {
                    await a.accept(requestId: item.id, userId: item.user.id);
                    if (context.mounted) {
                      showSuccessToast(context, 'Теперь вы друзья');
                    }
                  }),
        ),
        const SizedBox(width: 8), // gap-2
        _IconBtn(
          icon: LucideIcons.x,
          filled: false,
          onPressed: _pending
              ? null
              : () => _run((a) =>
                  a.decline(requestId: item.id, userId: item.user.id)),
        ),
      ],
    );
  }
}

/// «Отменить» (outline, sm) — для исходящих заявок.
class _CancelAction extends ConsumerStatefulWidget {
  const _CancelAction({required this.item});
  final Friendship item;

  @override
  ConsumerState<_CancelAction> createState() => _CancelActionState();
}

class _CancelActionState extends ConsumerState<_CancelAction> {
  bool _pending = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return OutlinedButton(
      onPressed: _pending
          ? null
          : () async {
              setState(() => _pending = true);
              try {
                await ref
                    .read(friendsActionsProvider.notifier)
                    .cancel(requestId: item.id, userId: item.user.id);
              } catch (_) {
                if (context.mounted) showErrorToast(context, 'Что-то пошло не так');
              } finally {
                if (mounted) setState(() => _pending = false);
              }
            },
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 36), // sm h-9
        padding: const EdgeInsets.symmetric(horizontal: 16), // px-4
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      child: const Text('Отменить'),
    );
  }
}

/// Квадратная sm-кнопка только с иконкой (size="sm" + h-4 w-4 icon).
class _IconBtn extends StatelessWidget {
  const _IconBtn({required this.icon, required this.filled, this.onPressed});

  final IconData icon;
  final bool filled;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final icn = Icon(icon, size: 16); // h-4 w-4
    final style = ButtonStyle(
      minimumSize: WidgetStateProperty.all(const Size(36, 36)), // h-9, px-4 ужимается
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(horizontal: 12),
      ),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
      ),
    );
    return filled
        ? FilledButton(onPressed: onPressed, style: style, child: icn)
        : OutlinedButton(onPressed: onPressed, style: style, child: icn);
  }
}

/// Tabs: grid w-full grid-cols-3. bg-card border rounded-lg p-1, активный —
/// bg-secondary (surface-hi). Высота h-10. Count-бейдж rounded-full bg-muted.
class _TabBar extends StatelessWidget {
  const _TabBar({
    required this.current,
    required this.counts,
    required this.onChanged,
  });

  final int current;
  final List<int> counts;
  final ValueChanged<int> onChanged;

  static const _labels = ['Друзья', 'Входящие', 'Исходящие'];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40, // h-10
      padding: const EdgeInsets.all(4), // p-1
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg), // rounded-lg
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          for (var i = 0; i < 3; i++)
            Expanded(
              child: _Trigger(
                label: _labels[i],
                count: counts[i],
                active: current == i,
                onTap: () => onChanged(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _Trigger extends StatelessWidget {
  const _Trigger({
    required this.label,
    required this.count,
    required this.active,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 1),
        decoration: BoxDecoration(
          color: active ? AppColors.secondary : null, // data-active:bg-secondary
          borderRadius: BorderRadius.circular(AppRadius.md), // rounded-md
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14, // text-sm
                  fontWeight: FontWeight.w500, // font-medium
                  // text-foreground/60 → active text-foreground
                  color: active
                      ? AppColors.foreground
                      : AppColors.foreground.withValues(alpha: 0.60),
                ),
              ),
            ),
            if (count > 0) ...[
              const SizedBox(width: 4), // ml-1
              // Цвет наследуется от триггера: active → foreground, иначе /60.
              _CountBadge(
                count,
                textColor: active
                    ? AppColors.foreground
                    : AppColors.foreground.withValues(alpha: 0.60),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// rounded-full bg-muted px-2 text-xs.
class _CountBadge extends StatelessWidget {
  const _CountBadge(this.value, {required this.textColor});
  final int value;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1), // px-2
      decoration: BoxDecoration(
        color: AppColors.muted,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        '$value',
        style: TextStyle(
          fontSize: 12, // text-xs
          color: textColor,
        ),
      ),
    );
  }
}
