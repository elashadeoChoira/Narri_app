import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/date_time_formatter.dart';
import 'package:my_new_app/core/widgets/cards/ar_status_card.dart';
import 'package:my_new_app/core/widgets/cards/final_track_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_checkbox_row.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';
import 'package:my_new_app/features/booking/bloc/booking_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_event.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_event.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class FinalTrackPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      safeTop: false,
      child: BlocBuilder<BookingBloc, BookingState>(
        builder: (context, bookingState) {
          return BlocBuilder<ProjectBloc, ProjectState>(
            builder: (context, projState) {
              return BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  return BlocBuilder<RecordingBloc, RecordingState>(
                    builder: (context, recState) {
                      final canSubmit =
                          projState.stage <= 5 && !bookingState.submitted;
                      final reviewing =
                          bookingState.submitted && !bookingState.shortlisted;
                      final shortlisted = bookingState.shortlisted;
                      final submittedOn = DateTimeFormatter.formatFullDate(
                        bookingState.submittedDate ?? DateTime.now(),
                      );

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (shortlisted)
                            Container(
                              color: NaariColors.crimson,
                              padding: EdgeInsets.fromLTRB(
                                24,
                                MediaQuery.paddingOf(context).top + 28,
                                24,
                                32,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 32,
                                        height: 32,
                                        padding: const EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          color: NaariColors.creamText,
                                          borderRadius: NaariRadii.fieldRadius,
                                        ),
                                        child: Image.asset(
                                          'assets/images/umg-crest.png',
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      const NaariEyebrow(
                                        'umg a&r',
                                        size: 13,
                                        color: NaariColors.creamText,
                                        letterSpacingEm: 0.26,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Shortlisted.',
                                    style: NaariTypography.display(
                                      size: 52,
                                      color: NaariColors.creamText,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    '${authState.firstName}, an A&R at '
                                    'Universal Music India has picked '
                                    '"${projState.title}" for the next '
                                    'listening round. Her voice, to the '
                                    'world — this is where it starts.',
                                    style: NaariTypography.body(
                                      size: 16,
                                      color: NaariColors.creamText,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                24,
                                MediaQuery.paddingOf(context).top + 12,
                                24,
                                0,
                              ),
                              child: NaariBackHeader(
                                backLabel: 'Project',
                                onBack: () => Get.back<void>(),
                              ),
                            ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const NaariEyebrow('Your final track'),
                                  const SizedBox(height: 12),
                                  FinalTrackCard(
                                    title: projState.title,
                                    artistName: authState.displayName,
                                    studioShortName:
                                        bookingState.selectedStudio.shortName,
                                    playing: recState.playbackPlaying,
                                    onTogglePlay: () => context
                                        .read<RecordingBloc>()
                                        .add(const RecordingPlaybackToggled()),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    '℗ 2026 Universal Music India · '
                                    'ISRC pending',
                                    style: NaariTypography.mono(),
                                  ),
                                  if (canSubmit) ...[
                                    const SizedBox(height: 18),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(20),
                                      decoration: BoxDecoration(
                                        color: NaariColors.creamDeep,
                                        borderRadius: NaariRadii.cardRadius,
                                        border: Border.all(
                                          color: NaariColors.line1,
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Send it to UMG A&R',
                                            style: NaariTypography.cardTitle(),
                                          ),
                                          const SizedBox(height: 10),
                                          Text(
                                            'Your track goes to the Universal '
                                            'Music India A&R team with your '
                                            'name, city and demo.',
                                            style: NaariTypography.body(
                                              size: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Spacer(),
                                    NaariCheckboxRow(
                                      checked: bookingState.agreeAr,
                                      alignTop: true,
                                      onToggle: () => context
                                          .read<BookingBloc>()
                                          .add(const BookingAgreeArToggled()),
                                      labelSpan: TextSpan(
                                        children: [
                                          const TextSpan(
                                            text: 'I agree to the ',
                                          ),
                                          TextSpan(
                                            text:
                                                'submission terms & conditions',
                                            style:
                                                NaariTypography.body(
                                                  size: 13,
                                                  color: NaariColors.blue,
                                                  height: 1.4,
                                                ).copyWith(
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                          ),
                                          const TextSpan(
                                            text:
                                                ' — my track can be '
                                                'reviewed by Universal '
                                                'Music India A&R.',
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    NaariButton(
                                      label: 'Submit to A&R',
                                      fullWidth: true,
                                      disabled: !bookingState.agreeAr,
                                      trailingIcon: LucideIcons.chevronRight,
                                      onPressed: () {
                                        context.read<BookingBloc>().add(
                                          const BookingSubmittedToAr(),
                                        );
                                        context.read<ProjectBloc>().add(
                                          const ProjectStageUpdated(6),
                                        );
                                      },
                                    ),
                                  ] else if (reviewing) ...[
                                    const SizedBox(height: 16),
                                    ArReviewingCard(submittedOn: submittedOn),
                                    const Spacer(),
                                    NaariButton(
                                      label:
                                          'Simulate A&R shortlist (prototype)',
                                      variant: NaariButtonVariant.outline,
                                      size: NaariButtonSize.md,
                                      fullWidth: true,
                                      leadingIcon: LucideIcons.bell,
                                      onPressed: () {
                                        context.read<BookingBloc>().add(
                                          const BookingShortlistSimulated(),
                                        );
                                        context.read<ProjectBloc>().add(
                                          const ProjectStageUpdated(7),
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 8),
                                    NaariButton(
                                      label: 'Back to your journey',
                                      variant: NaariButtonVariant.ghost,
                                      fullWidth: true,
                                      onPressed: () => unawaited(
                                        Get.offNamed<void>(AppRoutes.project),
                                      ),
                                    ),
                                  ] else ...[
                                    const SizedBox(height: 14),
                                    const ArWhatHappensNextCard(),
                                    const Spacer(),
                                    NaariButton(
                                      label: 'Share the news',
                                      fullWidth: true,
                                      leadingIcon: LucideIcons.share2,
                                      onPressed: () => unawaited(
                                        Get.offAllNamed<void>(
                                          AppRoutes.project,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
