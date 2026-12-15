import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';

class LyricsDraftCard extends StatefulWidget {
  const new({
    required this.lyrics,
    required this.mood,
    required this.onLyricsChanged,
    required this.onTryAnother,
    super.key,
  });

  final String lyrics;
  final String mood;
  final ValueChanged<String> onLyricsChanged;
  final VoidCallback onTryAnother;

  @override
  State<LyricsDraftCard> createState() => _LyricsDraftCardState();
}

class _LyricsDraftCardState extends State<LyricsDraftCard> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.lyrics);
  }

  @override
  void didUpdateWidget(covariant LyricsDraftCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.lyrics != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.lyrics,
        selection: TextSelection.collapsed(offset: widget.lyrics.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: NaariColors.paper,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
        boxShadow: NaariSpacing.cardShadow,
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
              const NaariEyebrow(
                'Draft 1 · tap to edit',
                color: NaariColors.ink3,
              ),
              Text(
                '${widget.mood} · English · 2 verses',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: NaariTypography.mono(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: TextField(
              controller: _controller,
              onChanged: widget.onLyricsChanged,
              maxLines: null,
              expands: true,
              style: NaariTypography.body(
                size: 16,
                color: NaariColors.ink1,
                height: 1.55,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(height: 12),
          NaariButton(
            label: 'Try another',
            variant: NaariButtonVariant.outline,
            size: NaariButtonSize.md,
            leadingIcon: LucideIcons.rotateCcw,
            onPressed: widget.onTryAnother,
          ),
        ],
      ),
    );
  }
}
