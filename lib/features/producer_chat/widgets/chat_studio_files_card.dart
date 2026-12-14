import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/data/models/chat_message_model.dart';

class ChatStudioFilesCard extends StatelessWidget {
  const new({
    required this.messageId,
    required this.takes,
    required this.studioShortName,
    required this.playingKey,
    required this.onToggleTakePlay,
    super.key,
  });

  final String messageId;
  final List<StudioTakeItem> takes;
  final String studioShortName;
  final String? playingKey;
  final ValueChanged<String> onToggleTakePlay;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: 280,
        maxWidth: MediaQuery.sizeOf(context).width * 0.86,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: NaariColors.paper,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
          ),
          border: Border.all(color: NaariColors.line1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const NaariEyebrow('Studio session files', color: NaariColors.blue),
            const SizedBox(height: 8),
            ...List<Widget>.generate(takes.length, (k) {
              final take = takes[k];
              final key = '${messageId}_$k';
              final isPlaying = playingKey == key;
              return Container(
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: NaariColors.line1)),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onToggleTakePlay(key),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: NaariColors.ink1,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          isPlaying ? LucideIcons.pause : LucideIcons.play,
                          size: 16,
                          color: NaariColors.creamText,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(take.name, style: NaariTypography.uiLabel()),
                          Text(
                            take.note,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: NaariTypography.body(
                              size: 12,
                              color: NaariColors.ink3,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      take.duration,
                      style: NaariTypography.mono(color: NaariColors.ink2),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 4),
            Text(
              'WAV 48k · $studioShortName · engineer session',
              style: NaariTypography.mono(size: 11),
            ),
          ],
        ),
      ),
    );
  }
}
