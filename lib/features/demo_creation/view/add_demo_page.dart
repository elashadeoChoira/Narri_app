import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/demo_option_card.dart';
import 'package:my_new_app/core/widgets/cards/recent_recordings_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_event.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class AddDemoPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      scrollContent: false,
      child: SingleChildScrollView(
        child: BlocBuilder<ProjectBloc, ProjectState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NaariBackHeader(
                  backLabel: 'Project',
                  onBack: () => Get.back<void>(),
                  onMinimize: () {
                    context.read<RecordingBloc>().add(
                      const RecordingAudioStoppedAll(),
                    );
                    context.read<ProjectBloc>().add(
                      const ProjectDocked(AppRoutes.addDemo),
                    );
                    unawaited(Get.offAllNamed<void>(AppRoutes.home));
                  },
                ),
                const SizedBox(height: 12),
                const NaariEyebrow('Step 1 of 5'),
                const SizedBox(height: 12),
                Text('Add your voice', style: NaariTypography.display()),
                const SizedBox(height: 12),
                Text(
                  'Just you singing. We build everything else around it.',
                  style: NaariTypography.body(),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.clock,
                      size: 16,
                      color: NaariColors.blue,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'About 5 minutes to a finished demo',
                        style: NaariTypography.mono(color: NaariColors.blue),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                DemoOptionCard(
                  icon: LucideIcons.mic,
                  title: 'Record in the app',
                  subtitle: 'Up to 4:00 per take · phone mic is enough',
                  isPrimary: true,
                  onTap: () {
                    context.read<ProjectBloc>().add(const ProjectDocked(null));
                    unawaited(Get.toNamed<void>(AppRoutes.record));
                  },
                ),
                const SizedBox(height: 12),
                DemoOptionCard(
                  icon: LucideIcons.upload,
                  title: 'Upload a file',
                  subtitle:
                      'Up to 4:00 · max 50 MB · MP3, WAV, M4A, voice note',
                  onTap: () => context.read<ProjectBloc>().add(
                    const ProjectUploadToggled(),
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => unawaited(Get.toNamed<void>(AppRoutes.lyrics)),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 44),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        children: [
                          const Icon(
                            LucideIcons.penLine,
                            size: 18,
                            color: NaariColors.blue,
                          ),
                          Text(
                            state.hasLyrics
                                ? 'Your lyrics · edit'
                                : 'Need help with lyrics?',
                            style: NaariTypography.uiLabel(
                              color: NaariColors.blue,
                            ).copyWith(decoration: TextDecoration.underline),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (state.uploadOpen) ...[
                  const SizedBox(height: 8),
                  RecentRecordingsCard(
                    files: NaariSeedData.recentRecordings,
                    onFilePicked: (_) {
                      context.read<RecordingBloc>().add(
                        const RecordingDroneStopped(),
                      );
                      context.read<ProjectBloc>().add(
                        const ProjectBuildStarted(),
                      );
                      unawaited(Get.toNamed<void>(AppRoutes.buildDemo));
                    },
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
