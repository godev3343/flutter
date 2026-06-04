// lib/features/chat/presentation/widgets/chat_composer.dart
//
// Поле ввода сообщения, закреплённое внизу треда. surface-инпут (rounded-2xl,
// multiline до 5 строк) + круглая lime-кнопка отправки. Кнопка активна только
// при непустом тексте. onTyping дёргается при наборе (задел под realtime-typing).
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class ChatComposer extends StatefulWidget {
  const ChatComposer({super.key, required this.onSend, this.onTyping});

  final ValueChanged<String> onSend;
  final VoidCallback? onTyping;

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  bool _canSend = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onChanged() {
    final can = _controller.text.trim().isNotEmpty;
    if (can != _canSend) setState(() => _canSend = can);
    if (can) widget.onTyping?.call();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
    _focus.requestFocus(); // оставляем клавиатуру открытой
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Полупрозрачная подложка как у glass-навбара, но статично (поверх ленты).
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: EdgeInsets.fromLTRB(
        12,
        8,
        12,
        8 + MediaQuery.of(context).padding.bottom,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focus,
              minLines: 1,
              maxLines: 5,
              textInputAction: TextInputAction.newline,
              textCapitalization: TextCapitalization.sentences,
              style: const TextStyle(fontSize: 15, color: AppColors.foreground),
              cursorColor: AppColors.primary,
              decoration: InputDecoration(
                hintText: 'Сообщение…',
                isDense: true,
                filled: true,
                fillColor: AppColors.surface,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-2xl
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          _SendButton(enabled: _canSend, onTap: _submit),
        ],
      ),
    );
  }
}

/// Круглая кнопка отправки 48×48. enabled → lime, иначе приглушённая surface-hi.
class _SendButton extends StatelessWidget {
  const _SendButton({required this.enabled, required this.onTap});

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: enabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: enabled ? AppColors.primary : AppColors.surfaceHi,
          shape: BoxShape.circle,
        ),
        child: Icon(
          LucideIcons.arrowUp,
          size: 22,
          color: enabled ? AppColors.primaryForeground : AppColors.textMute,
        ),
      ),
    );
  }
}
