import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/currency_formatter.dart';
import 'package:my_new_app/core/widgets/cards/booking_confirmation_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';
import 'package:my_new_app/features/booking/bloc/booking_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_bloc.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_event.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class BookingConfirmPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      safeTop: false,
      child: BlocBuilder<BookingBloc, BookingState>(
        builder: (context, bookingState) {
          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              return BlocBuilder<ProducerChatBloc, ProducerChatState>(
                builder: (context, chatState) {
                  return BlocBuilder<ProjectBloc, ProjectState>(
                    builder: (context, projState) {
                      final studio = bookingState.selectedStudio;
                      final paidAmount = CurrencyFormatter.formatInr(
                        studio.discountedTotal,
                      );
                      final payMethodLabel = bookingState.payMethod != null
                          ? 'UPI · ${bookingState.payMethod}'
                          : 'UPI';

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            color: NaariColors.blue,
                            padding: EdgeInsets.fromLTRB(
                              24,
                              MediaQuery.paddingOf(context).top + 28,
                              24,
                              32,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const NaariEyebrow(
                                  'Session booked',
                                  color: NaariColors.creamText,
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  'See you at the studio, '
                                  '${authState.firstName}.',
                                  style: NaariTypography.display(
                                    size: 44,
                                    color: NaariColors.creamText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  BookingConfirmationCard(
                                    studioName: studio.name,
                                    studioAddress: studio.address,
                                    dayLabel: bookingState.day ?? '—',
                                    slotRangeLabel: bookingState.slotRangeLabel,
                                    producerName: chatState.activeProducer.name,
                                    paidLabel: '$paidAmount · $payMethodLabel',
                                    upiRef: bookingState.upiRef.isEmpty
                                        ? '—'
                                        : bookingState.upiRef,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    "We'll message you the day before. "
                                    'Warm up, drink water, and sing it '
                                    'the way you did in your demo.',
                                    style: NaariTypography.body(size: 14),
                                  ),
                                  const Spacer(),
                                  NaariButton(
                                    label: 'Session recorded (prototype)',
                                    variant: NaariButtonVariant.secondary,
                                    fullWidth: true,
                                    leadingIcon: LucideIcons.check,
                                    onPressed: () {
                                      context.read<ProjectBloc>().add(
                                        const ProjectStageUpdated(5),
                                      );
                                      context.read<ProducerChatBloc>().add(
                                        ProducerPostStudioStarted(
                                          singerFirstName: authState.firstName,
                                          scaleName: projState.scaleName,
                                        ),
                                      );
                                      unawaited(
                                        Get.offNamedUntil<void>(
                                          AppRoutes.chat,
                                          (route) =>
                                              route.settings.name ==
                                                  AppRoutes.project ||
                                              route.settings.name ==
                                                  AppRoutes.home,
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 10),
                                  NaariButton(
                                    label: 'Back to your journey',
                                    variant: NaariButtonVariant.ghost,
                                    fullWidth: true,
                                    onPressed: () => unawaited(
                                      Get.offAllNamed<void>(AppRoutes.project),
                                    ),
                                  ),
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
