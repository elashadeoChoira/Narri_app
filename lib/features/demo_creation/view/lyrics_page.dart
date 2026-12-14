import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/lyrics_draft_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_pill_chip.dart';
import 'package:my_new_app/core/widgets/elements/naari_text_field.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class LyricsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      resizeToAvoidBottomInset: true,
      child: BlocBuilder<ProjectBloc, ProjectState>(
        builder: (context, state) {
          final writeLabel = state.lyricsBusy
              ? 'Writing…'
              : state.hasLyrics
              ? 'Write again'
              : 'Write lyrics';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NaariBackHeader(
                backLabel: 'Home',
                onBack: () => Get.back<void>(),
              ),
              const SizedBox(height: 8),
              const NaariEyebrow('AI lyrics writer', color: NaariColors.blue),
              const SizedBox(height: 10),
              Text(
                'What is the song about?',
                style: NaariTypography.display(size: state.hasLyrics ? 32 : 40),
              ),
              const SizedBox(height: 8),
              Text(
                'A few words are enough. Change anything you like.',
                style: NaariTypography.body(),
              ),
              const SizedBox(height: 12),
              NaariTextField(
                value: state.lyricTheme,
                hintText:
                    'e.g. missing home during the first monsoon in a new city',
                height: 50,
                onChanged: (v) => context.read<ProjectBloc>().add(
                  ProjectLyricThemeChanged(v),
                ),
              ),
              const SizedBox(height: 10),
              Text('Mood', style: NaariTypography.uiLabel(size: 13)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: NaariSeedData.moods
                    .map(
                      (m) => NaariPillChip(
                        label: m,
                        selected: state.mood == m,
                        height: 36,
                        onTap: () => context.read<ProjectBloc>().add(
                          ProjectMoodSelected(m),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              NaariButton(
                label: writeLabel,
                variant: NaariButtonVariant.secondary,
                fullWidth: true,
                disabled: state.lyricsBusy,
                leadingIcon: LucideIcons.sparkles,
                onPressed: () => context.read<ProjectBloc>().add(
                  const ProjectLyricsGenerated(),
                ),
              ),
              if (state.hasLyrics) ...[
                const SizedBox(height: 12),
                Expanded(
                  child: LyricsDraftCard(
                    lyrics: state.lyrics,
                    mood: state.mood,
                    onLyricsChanged: (v) =>
                        context.read<ProjectBloc>().add(ProjectLyricsEdited(v)),
                    onTryAnother: () => context.read<ProjectBloc>().add(
                      const ProjectLyricsGenerated(),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                NaariButton(
                  label: 'Use these and record',
                  fullWidth: true,
                  trailingIcon: LucideIcons.chevronRight,
                  onPressed: () {
                    context.read<ProjectBloc>().add(const ProjectDocked(null));
                    unawaited(Get.toNamed<void>(AppRoutes.record));
                  },
                ),
              ] else
                const Spacer(),
            ],
          );
        },
      ),
    );
  }
}
