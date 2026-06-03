// lib/features/friends/presentation/widgets/search_users_panel.dart
//
// Порт ../frontend/src/features/friends/components/search-users-panel.tsx.
// Поиск с дебаунсом 300мс. <2 символов → плейсхолдер мгновенно (минуя дебаунс).
// Состояния результата: pending → 3 скелетона, error → «Ошибка поиска»,
// empty → «Никого не нашли», данные → список UserCard с inline FriendshipButton.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../application/friends_controllers.dart';
import 'friendship_button.dart';
import 'user_card.dart';

class SearchUsersPanel extends ConsumerStatefulWidget {
  const SearchUsersPanel({super.key});

  @override
  ConsumerState<SearchUsersPanel> createState() => _SearchUsersPanelState();
}

class _SearchUsersPanelState extends ConsumerState<SearchUsersPanel> {
  final _controller = TextEditingController();
  Timer? _debounce;
  String _effective = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    // <2 символов — игнорируем дебаунс, плейсхолдер мгновенно.
    if (value.trim().length < 2) {
      setState(() => _effective = value);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) setState(() => _effective = value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasQuery = _effective.trim().length >= 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // relative — иконка поиска слева внутри поля (pl-9).
        TextField(
          controller: _controller,
          onChanged: _onChanged,
          decoration: const InputDecoration(
            hintText: 'Поиск пользователей…',
            prefixIcon: Icon(
              LucideIcons.search,
              size: 16, // h-4 w-4
              color: AppColors.mutedForeground,
            ),
            prefixIconConstraints: BoxConstraints(minWidth: 40, minHeight: 40),
          ),
        ),
        const SizedBox(height: 12), // space-y-3
        if (!hasQuery)
          const _Hint('Введите минимум 2 символа.')
        else
          _results(),
      ],
    );
  }

  Widget _results() {
    final search = ref.watch(searchUsersControllerProvider(_effective));
    return search.when(
      loading: () => Column(
        children: List.generate(
          3,
          (i) => Padding(
            padding: EdgeInsets.only(bottom: i == 2 ? 0 : 8),
            child: const _SkeletonRow(),
          ),
        ),
      ),
      error: (_, _) => const Text(
        'Ошибка поиска',
        style: TextStyle(fontSize: 14, color: AppColors.destructive),
      ),
      data: (users) {
        if (users == null) return const SizedBox.shrink();
        if (users.isEmpty) return const _Hint('Никого не нашли');
        return Column(
          children: [
            for (final user in users)
              Padding(
                padding: const EdgeInsets.only(bottom: 8), // space-y-2
                child: UserCard(
                  user: user,
                  action: FriendshipButton(
                    userId: user.id,
                    status: user.friendshipStatus,
                    friendshipId: user.friendshipId,
                    size: FriendshipButtonSize.sm,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
          fontSize: 14, // text-sm
          color: AppColors.mutedForeground,
        ),
      );
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64, // h-16
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
    );
  }
}
