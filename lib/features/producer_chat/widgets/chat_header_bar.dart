import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_avatar.dart';
import 'package:my_new_app/data/models/producer_model.dart';

class ChatHeaderBar extends StatelessWidget {
  const new({
    required this.producer,
    required this.statusText,
    required this.onBack,
    super.key,
  });

  final ProducerModel producer;
  final String statusText;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: const BoxDecoration(
        color: NaariColors.paper,
        border: Border(bottom: BorderSide(color: NaariColors.line1)),
      ),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onBack,
            child: const SizedBox(
              width: 44,
              height: 44,
              child: Icon(
                LucideIcons.chevronLeft,
                size: 24,
                color: NaariColors.ink2,
              ),
            ),
          ),
          const SizedBox(width: 6),
          NaariAvatar(
            initials: producer.initials,
            backgroundColor: producer.avatarBg,
            size: 40,
            fontSize: 16,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(producer.name, style: NaariTypography.cardTitle(size: 16)),
                Text(
                  statusText,
                  style: NaariTypography.body(
                    size: 12,
                    color: NaariColors.ink3,
                    height: 1.3,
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
