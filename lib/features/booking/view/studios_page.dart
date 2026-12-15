import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/studio_card.dart';
import 'package:my_new_app/core/widgets/cards/studio_map_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/repositories/studio_producer_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';
import 'package:my_new_app/features/booking/bloc/booking_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_event.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';

class StudiosPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final studios = Get.find<StudioRepository>().getStudios();

    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
      scrollContent: false,
      child: BlocBuilder<BookingBloc, BookingState>(
        builder: (context, state) {
          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NaariBackHeader(
                    backLabel: 'Producer',
                    onBack: () => Get.back<void>(),
                  ),
                  const SizedBox(height: 8),
                  const NaariEyebrow('Step 4 of 5'),
                  const SizedBox(height: 8),
                  Text(
                    'Studios near ${authState.displayCity}',
                    style: NaariTypography.display(),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your producer joins remotely. naari covers the room.',
                    style: NaariTypography.body(),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.only(bottom: 12),
                      children: [
                        StudioMapCard(
                          studios: studios,
                          selectedStudioId: state.studioId,
                          onStudioTap: (studio) => context
                              .read<BookingBloc>()
                              .add(BookingStudioSelected(studio.id)),
                        ),
                        const SizedBox(height: 12),
                        ...studios.map(
                          (s) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: StudioCard(
                              studio: s,
                              selected: state.studioId == s.id,
                              onTap: () => context.read<BookingBloc>().add(
                                BookingStudioSelected(s.id),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  NaariButton(
                    label: 'Book your recording',
                    fullWidth: true,
                    disabled: state.studioId == null,
                    trailingIcon: LucideIcons.chevronRight,
                    onPressed: () =>
                        unawaited(Get.toNamed<void>(AppRoutes.book)),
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
