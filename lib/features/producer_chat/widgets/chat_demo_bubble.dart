import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';

class ChatDemoBubble extends StatelessWidget {
  const new({required this.title, required this.meta, super.key});

  final String title;
  final String meta;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.80,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: NaariColors.blue,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const NaariEyebrow('AI demo', color: NaariColors.creamText),
            const SizedBox(height: 8),
            Text(
              title,
              style: NaariTypography.display(
                size: 22,
                color: NaariColors.creamText,
                height: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              meta,
              style: NaariTypography.mono(color: NaariColors.creamText),
            ),
          ],
        ),
      ),
    );
  }
}
