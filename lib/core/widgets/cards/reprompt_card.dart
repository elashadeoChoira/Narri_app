import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_pill_chip.dart';
import 'package:my_new_app/core/widgets/elements/naari_text_field.dart';

class RepromptCard extends StatelessWidget {
  const new({
    required this.versionLabel,
    required this.chips,
    required this.selectedChip,
    required this.customPrompt,
    required this.canRebuild,
    required this.onChipTap,
    required this.onCustomPromptChanged,
    required this.onRebuild,
    super.key,
  });

  final String versionLabel;
  final List<String> chips;
  final String? selectedChip;
  final String customPrompt;
  final bool canRebuild;
  final ValueChanged<String> onChipTap;
  final ValueChanged<String> onCustomPromptChanged;
  final VoidCallback onRebuild;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: NaariColors.creamDeep,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              Text(
                'Not quite right? Tell the AI.',
                style: NaariTypography.cardTitle(size: 16),
              ),
              Text(versionLabel, style: NaariTypography.mono()),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: chips
                .map(
                  (chip) => NaariPillChip(
                    label: chip,
                    selected: selectedChip == chip,
                    onTap: () => onChipTap(chip),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 10),
          NaariTextField(
            value: customPrompt,
            onChanged: onCustomPromptChanged,
            hintText:
                'Or say it in your words — e.g. keep only tabla and guitar',
            height: 46,
            fontSize: 14,
          ),
          const SizedBox(height: 10),
          NaariButton(
            label: 'Rebuild the demo',
            variant: NaariButtonVariant.secondary,
            fullWidth: true,
            disabled: !canRebuild,
            leadingIcon: LucideIcons.rotateCcw,
            onPressed: onRebuild,
          ),
        ],
      ),
    );
  }
}
