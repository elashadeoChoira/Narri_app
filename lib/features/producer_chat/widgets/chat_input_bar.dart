import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/widgets/elements/naari_text_field.dart';

class ChatInputBar extends StatelessWidget {
  const new({
    required this.draft,
    required this.onDraftChanged,
    required this.onSend,
    super.key,
  });

  final String draft;
  final ValueChanged<String> onDraftChanged;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: NaariColors.cream,
        border: Border(top: BorderSide(color: NaariColors.line1)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: NaariTextField(
                value: draft,
                hintText: 'Write a message',
                height: 50,
                fontSize: 15,
                onChanged: onDraftChanged,
                onSubmitted: (_) => onSend(),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onSend,
              child: Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  color: NaariColors.crimson,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  LucideIcons.send,
                  size: 20,
                  color: NaariColors.creamText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
