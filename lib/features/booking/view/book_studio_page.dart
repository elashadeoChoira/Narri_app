import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/currency_formatter.dart';
import 'package:my_new_app/core/widgets/cards/booking_cost_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/booking/bloc/booking_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_event.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_bloc.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_state.dart';

class BookStudioPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 18),
      child: BlocConsumer<BookingBloc, BookingState>(
        listenWhen: (prev, curr) => !prev.booked && curr.booked,
        listener: (context, state) {
          unawaited(Get.offNamed<void>(AppRoutes.confirm));
        },
        builder: (context, state) {
          return BlocBuilder<ProducerChatBloc, ProducerChatState>(
            builder: (context, chatState) {
              final studio = state.selectedStudio;
              final fullLabel = CurrencyFormatter.formatInr(
                studio.threeHourFullTotal,
              );
              final payLabel = CurrencyFormatter.formatInr(
                studio.discountedTotal,
              );
              final ctaText = state.paying
                  ? 'Opening ${state.payMethod ?? 'UPI'}…'
                  : state.payMethod != null
                  ? 'Pay $payLabel with ${state.payMethod}'
                  : 'Pick a UPI app';

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NaariBackHeader(
                    backLabel: 'Studios',
                    onBack: () => Get.back<void>(),
                  ),
                  const SizedBox(height: 6),
                  Text(studio.name, style: NaariTypography.display(size: 26)),
                  const SizedBox(height: 4),
                  Text(
                    '${studio.address} · ${studio.distance}',
                    style: NaariTypography.mono(),
                  ),
                  const SizedBox(height: 12),
                  Text('Pick a day', style: NaariTypography.uiLabel(size: 13)),
                  const SizedBox(height: 8),
                  Row(
                    children: List<Widget>.generate(
                      NaariSeedData.bookingDays.length,
                      (i) {
                        final day = NaariSeedData.bookingDays[i];
                        final selected = state.day == day.fullLabel;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: i == NaariSeedData.bookingDays.length - 1
                                  ? 0
                                  : 8,
                            ),
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => context.read<BookingBloc>().add(
                                BookingDaySelected(day.fullLabel),
                              ),
                              child: Container(
                                height: 56,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? NaariColors.blue
                                      : NaariColors.paper,
                                  borderRadius: NaariRadii.fieldRadius,
                                  border: Border.all(
                                    color: selected
                                        ? Colors.transparent
                                        : NaariColors.line2,
                                    width: selected ? 2 : 1,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    NaariEyebrow(
                                      day.dayOfWeek,
                                      color: selected
                                          ? NaariColors.creamText
                                          : NaariColors.ink1,
                                    ),
                                    Text(
                                      day.dayNumber,
                                      style: NaariTypography.display(
                                        size: 22,
                                        color: selected
                                            ? NaariColors.creamText
                                            : NaariColors.ink1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Pick a time · 3-hour session',
                    style: NaariTypography.uiLabel(size: 13),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: List<Widget>.generate(
                      NaariSeedData.bookingSlots.length,
                      (i) {
                        final slot = NaariSeedData.bookingSlots[i];
                        final selected = state.slot == slot;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: i == NaariSeedData.bookingSlots.length - 1
                                  ? 0
                                  : 8,
                            ),
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => context.read<BookingBloc>().add(
                                BookingSlotSelected(slot),
                              ),
                              child: Container(
                                height: 44,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? NaariColors.blue
                                      : NaariColors.paper,
                                  borderRadius: NaariRadii.fieldRadius,
                                  border: Border.all(
                                    color: selected
                                        ? Colors.transparent
                                        : NaariColors.line2,
                                    width: selected ? 2 : 1,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  slot,
                                  style: NaariTypography.mono(
                                    size: 14,
                                    color: selected
                                        ? NaariColors.creamText
                                        : NaariColors.ink1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  BookingCostCard(
                    fullAmountLabel: fullLabel,
                    producerName: chatState.activeProducer.name,
                    discountAmountLabel: payLabel,
                    youPayLabel: payLabel,
                  ),
                  const SizedBox(height: 12),
                  const NaariEyebrow(
                    'Pay with UPI · ${NaariSeedData.upiVpa}',
                    color: NaariColors.ink3,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: List<Widget>.generate(
                      NaariSeedData.upiMethods.length,
                      (i) {
                        final m = NaariSeedData.upiMethods[i];
                        final selected = state.payMethod == m.label;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: i == NaariSeedData.upiMethods.length - 1
                                  ? 0
                                  : 6,
                            ),
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => context.read<BookingBloc>().add(
                                BookingPayMethodSelected(m.label),
                              ),
                              child: Container(
                                height: 44,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? NaariColors.blue
                                      : NaariColors.paper,
                                  borderRadius: NaariRadii.fieldRadius,
                                  border: Border.all(
                                    color: selected
                                        ? Colors.transparent
                                        : NaariColors.line2,
                                    width: selected ? 2 : 1,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  m.label,
                                  style: NaariTypography.uiLabel(
                                    size: 13,
                                    color: selected
                                        ? NaariColors.creamText
                                        : NaariColors.ink1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const Spacer(),
                  NaariButton(
                    label: ctaText,
                    fullWidth: true,
                    disabled: !state.canPay,
                    leadingIcon: LucideIcons.smartphone,
                    onPressed: () => context.read<BookingBloc>().add(
                      const BookingPaymentStarted(),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
