import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/bindings/app_binding.dart';
import 'package:my_new_app/app/routes/app_pages.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/services/naari_navigation_service.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/widgets/shell/docked_session_bar.dart';
import 'package:my_new_app/core/widgets/shell/persistent_player_bar.dart';
import 'package:my_new_app/core/widgets/shell/player_tracks_sheet.dart';
import 'package:my_new_app/core/widgets/shell/shortlist_notification_banner.dart';
import 'package:my_new_app/data/models/track_item_model.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_event.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/player/bloc/player_bloc.dart';
import 'package:my_new_app/features/player/bloc/player_event.dart';
import 'package:my_new_app/features/player/bloc/player_state.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';
import 'package:my_new_app/l10n/l10n.dart';

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final navService = Get.isRegistered<NaariNavigationService>()
        ? Get.find<NaariNavigationService>()
        : Get.put<NaariNavigationService>(
            NaariNavigationService(),
            permanent: true,
          );
    const authRepo = AuthRepository();
    const projectRepo = ProjectRepository();

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => AuthBloc(repository: authRepo)),
        BlocProvider<ProjectBloc>(
          create: (_) => ProjectBloc(repository: projectRepo),
        ),
        BlocProvider<RecordingBloc>(
          create: (_) => RecordingBloc(feedbackService: navService),
        ),
        BlocProvider<ProducerChatBloc>(create: (_) => ProducerChatBloc()),
        BlocProvider<BookingBloc>(create: (_) => BookingBloc()),
        BlocProvider<PlayerBloc>(create: (_) => PlayerBloc()),
      ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'naari',
        theme: NaariTheme.light,
        initialBinding: AppBinding(),
        initialRoute: AppRoutes.language,
        getPages: AppPages.routes,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routingCallback: (routing) {
          navService.onRouteChanged(routing?.current);
        },
        builder: (context, child) {
          return _NaariShell(
            navService: navService,
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _NaariShell extends StatelessWidget {
  const new({required this.navService, required this.child});

  final NaariNavigationService navService;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Expanded(child: child),
            Obx(() {
              final currentRoute = navService.currentRoute.value;
              return BlocBuilder<ProjectBloc, ProjectState>(
                builder: (context, projState) {
                  final dockedRoute = projState.dockedRoute;
                  final inCreationFlow = AppRoutes.creationFlowRoutes.contains(
                    currentRoute,
                  );

                  if (dockedRoute != null && !inCreationFlow) {
                    return DockedSessionBar(
                      dockedRoute: dockedRoute,
                      projectTitle: projState.title,
                      onResume: () {
                        context.read<ProjectBloc>().add(
                          const ProjectDocked(null),
                        );
                        unawaited(Get.toNamed<void>(dockedRoute));
                      },
                      onDiscard: () => context.read<ProjectBloc>().add(
                        const ProjectDocked(null),
                      ),
                    );
                  }

                  final showPlayer =
                      dockedRoute == null &&
                      AppRoutes.playerBarRoutes.contains(currentRoute);

                  if (!showPlayer) {
                    return const SizedBox.shrink();
                  }

                  return BlocBuilder<PlayerBloc, PlayerState>(
                    builder: (context, playerState) {
                      final tracks = _buildTrackLibrary(projState);
                      final activeTrack = tracks.firstWhere(
                        (t) => t.keyId == playerState.trackKey,
                        orElse: () => tracks[1],
                      );

                      return PersistentPlayerBar(
                        track: activeTrack,
                        playing: playerState.playing,
                        positionSec: playerState.positionSec,
                        onTogglePlay: () => context.read<PlayerBloc>().add(
                          PlayerTogglePlayPressed(
                            durationSec: activeTrack.durationSec,
                          ),
                        ),
                        onOpenSheet: () => unawaited(
                          PlayerTracksSheet.show(
                            tracks: tracks,
                            activeKeyId: activeTrack.keyId,
                            onTrackSelected: (picked) =>
                                context.read<PlayerBloc>().add(
                                  PlayerTrackPicked(
                                    trackKey: picked.keyId,
                                    durationSec: picked.durationSec,
                                  ),
                                ),
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            }),
          ],
        ),
        BlocBuilder<BookingBloc, BookingState>(
          builder: (context, bookingState) {
            if (!bookingState.showShortlistNotif) {
              return const SizedBox.shrink();
            }
            return BlocBuilder<ProjectBloc, ProjectState>(
              builder: (context, projState) {
                return Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: ShortlistNotificationBanner(
                    songTitle: projState.title,
                    onTap: () {
                      context.read<BookingBloc>().add(
                        const BookingNotificationDismissed(),
                      );
                      unawaited(Get.toNamed<void>(AppRoutes.finalTrack));
                    },
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  List<TrackItemModel> _buildTrackLibrary(ProjectState projState) {
    return [
      TrackItemModel(
        keyId: 'cur',
        title: projState.title,
        subtitle:
            'v${projState.totalVersionCount} · ${projState.scaleName} · '
            '${projState.bpm} BPM',
        artBg: NaariColors.crimson,
        durationSec: 168,
      ),
      const TrackItemModel(
        keyId: 'p2-v3',
        title: 'Saawan',
        subtitle: 'v3 master · C major · 84 BPM',
        artBg: NaariColors.blue,
        durationSec: 151,
      ),
      const TrackItemModel(
        keyId: 'p2-v1',
        title: 'Saawan',
        subtitle: 'v1 AI demo · C major',
        artBg: NaariColors.blue,
        durationSec: 148,
      ),
      const TrackItemModel(
        keyId: 'p3-v1',
        title: 'Khwaab',
        subtitle: 'v1 AI demo · A minor · 96 BPM',
        artBg: NaariColors.ink1,
        durationSec: 182,
      ),
    ];
  }
}
