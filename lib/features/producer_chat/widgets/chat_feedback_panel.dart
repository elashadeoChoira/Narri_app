import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_pill_chip.dart';
import 'package:my_new_app/core/widgets/elements/naari_text_field.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/chat_message_model.dart';

class ChatFeedbackPanel extends StatelessWidget {
  const new({
    required this.kind,
    required this.revRound,
    required this.mixRound,
    required this.masterRound,
    required this.selectedSuggestion,
    required this.customOpen,
    required this.customText,
    required this.canSubmit,
    required this.onSuggestionTap,
    required this.onToggleCustom,
    required this.onCustomTextChanged,
    required this.onSubmitFeedback,
    required this.onApprove,
    super.key,
  });

  final FeedbackKind kind;
  final int revRound;
  final int mixRound;
  final int masterRound;
  final String? selectedSuggestion;
  final bool customOpen;
  final String customText;
  final bool canSubmit;
  final ValueChanged<String> onSuggestionTap;
  final VoidCallback onToggleCustom;
  final ValueChanged<String> onCustomTextChanged;
  final VoidCallback onSubmitFeedback;
  final VoidCallback onApprove;

  @override
  Widget build(BuildContext context) {
    final title = switch (kind) {
      FeedbackKind.mix => 'Your mix notes · round $mixRound',
      FeedbackKind.master => 'Your master notes · round $masterRound',
      FeedbackKind.arrangement => 'Your call · arrangement round $revRound',
    };
    final sendLabel = kind == FeedbackKind.arrangement
        ? 'Ask for this change'
        : 'Send these notes';
    final approveLabel = switch (kind) {
      FeedbackKind.mix => 'Approve the mix',
      FeedbackKind.master => 'Approve the master',
      FeedbackKind.arrangement => 'This is the one',
    };
    final suggestions = NaariSeedData.feedbackSuggestions[kind] ?? const [];

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: NaariColors.creamDeep,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NaariEyebrow(title, color: NaariColors.ink3),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...suggestions.map(
                (label) => NaariPillChip(
                  label: label,
                  selected: selectedSuggestion == label,
                  onTap: () => onSuggestionTap(label),
                ),
              ),
              NaariPillChip(
                label: 'Something else',
                selected: customOpen,
                dashed: true,
                leadingIcon: customOpen ? LucideIcons.x : LucideIcons.plus,
                onTap: onToggleCustom,
              ),
            ],
          ),
          if (customOpen) ...[
            const SizedBox(height: 10),
            NaariTextField(
              value: customText,
              hintText: 'e.g. drop the drums in the second verse',
              helperText: 'Say it in your own words.',
              height: 48,
              fontSize: 15,
              autofocus: true,
              onChanged: onCustomTextChanged,
            ),
          ],
          const SizedBox(height: 10),
          NaariButton(
            label: sendLabel,
            variant: NaariButtonVariant.secondary,
            size: NaariButtonSize.md,
            fullWidth: true,
            disabled: !canSubmit,
            leadingIcon: LucideIcons.send,
            onPressed: onSubmitFeedback,
          ),
          const SizedBox(height: 10),
          NaariButton(
            label: approveLabel,
            variant: NaariButtonVariant.outline,
            size: NaariButtonSize.md,
            fullWidth: true,
            leadingIcon: LucideIcons.check,
            onPressed: onApprove,
          ),
        ],
      ),
    );
  }
}
