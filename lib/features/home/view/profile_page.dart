import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/home_action_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';
import 'package:my_new_app/features/home/widgets/home_profile_app_bar.dart';
import 'package:my_new_app/features/home/widgets/home_profile_navigation_bar.dart';

class ProfilePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: EdgeInsets.zero,
      drawer: const HomeProfileDrawer(),
      scrollContent: false,
      child: Column(
        children: [
          const HomeProfileAppBar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              child: BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  final totalCount = 1 + NaariSeedData.savedProjects.length;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 32,
                                    backgroundColor: NaariColors.crimson,
                                    child: Text(
                                      authState.firstName
                                          .substring(0, 1)
                                          .toUpperCase(),
                                      style: NaariTypography.display(
                                        size: 26,
                                        color: NaariColors.creamText,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          authState.displayName,
                                          style: NaariTypography.display(
                                            size: 22,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          authState.phone,
                                          style: NaariTypography.body(
                                            size: 14,
                                            color: NaariColors.ink3,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 28),
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: NaariEyebrow(
                                  'Your work',
                                  color: NaariColors.ink3,
                                ),
                              ),
                              const SizedBox(height: 10),
                              HomeSecondaryActionCard(
                                eyebrow: 'My projects',
                                eyebrowColor: NaariColors.ink3,
                                title: 'My projects · $totalCount',
                                subtitle: 'Saawan, Khwaab and your new song',
                                icon: LucideIcons.folderOpen,
                                onTap: () => unawaited(
                                  Get.toNamed<void>(AppRoutes.projects),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const HomeProfileNavigationBar(selectedTab: HomeProfileTab.profile),
        ],
      ),
    );
  }
}
