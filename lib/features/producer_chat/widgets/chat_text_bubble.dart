import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class ChatTextBubble extends StatelessWidget {
  const new({required this.text, required this.isFromSinger, super.key});

  final String text;
  final bool isFromSinger;

  @override
  Widget build(BuildContext context) {
    final bg = isFromSinger ? NaariColors.ink1 : NaariColors.paper;
    final fg = isFromSinger ? NaariColors.creamText : NaariColors.ink1;
    final radius = isFromSinger
        ? const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(4),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
          );

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.78,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: radius,
          border: isFromSinger ? null : Border.all(color: NaariColors.line1),
        ),
        child: Text(text, style: NaariTypography.body(color: fg, height: 1.45)),
      ),
    );
  }
}
