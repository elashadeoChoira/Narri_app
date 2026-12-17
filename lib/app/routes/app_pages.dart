import 'package:get/get.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/features/auth/view/aadhaar_gender_page.dart';
import 'package:my_new_app/features/auth/view/experience_page.dart';
import 'package:my_new_app/features/auth/view/intro_page.dart';
import 'package:my_new_app/features/auth/view/language_page.dart';
import 'package:my_new_app/features/auth/view/name_page.dart';
import 'package:my_new_app/features/auth/view/otp_page.dart';
import 'package:my_new_app/features/auth/view/splash_page.dart';
import 'package:my_new_app/features/auth/view/welcome_page.dart';
import 'package:my_new_app/features/booking/view/book_studio_page.dart';
import 'package:my_new_app/features/booking/view/booking_confirm_page.dart';
import 'package:my_new_app/features/booking/view/final_track_page.dart';
import 'package:my_new_app/features/booking/view/studios_page.dart';
import 'package:my_new_app/features/demo_creation/view/add_demo_page.dart';
import 'package:my_new_app/features/demo_creation/view/ai_model_page.dart';
import 'package:my_new_app/features/demo_creation/view/build_demo_page.dart';
import 'package:my_new_app/features/demo_creation/view/lyrics_page.dart';
import 'package:my_new_app/features/demo_creation/view/playback_page.dart';
import 'package:my_new_app/features/demo_creation/view/record_page.dart';
import 'package:my_new_app/features/demo_creation/view/scale_page.dart';
import 'package:my_new_app/features/home/view/home_page.dart';
import 'package:my_new_app/features/home/view/profile_page.dart';
import 'package:my_new_app/features/producer_chat/view/producer_chat_page.dart';
import 'package:my_new_app/features/producer_chat/view/producers_page.dart';
import 'package:my_new_app/features/projects/view/project_journey_page.dart';
import 'package:my_new_app/features/projects/view/projects_list_page.dart';

/// GetX route table for all naari screens.
abstract final class AppPages {
  static final List<GetPage<dynamic>> routes = [
    GetPage<void>(
      name: AppRoutes.language,
      page: LanguagePage.new,
      transition: Transition.fadeIn,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.splash,
      page: SplashPage.new,
      transition: Transition.fadeIn,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.intro,
      page: IntroPage.new,
      transition: Transition.fadeIn,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.welcome,
      page: WelcomePage.new,
      transition: Transition.fadeIn,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.name,
      page: NamePage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.otp,
      page: OtpPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.experience,
      page: ExperiencePage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.aadhaarGender,
      page: AadhaarGenderPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.home,
      page: HomePage.new,
      transition: Transition.fadeIn,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.profile,
      page: ProfilePage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.projects,
      page: ProjectsListPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.project,
      page: ProjectJourneyPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.addDemo,
      page: AddDemoPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.lyrics,
      page: LyricsPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.record,
      page: RecordPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.scale,
      page: ScalePage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.aiModel,
      page: AiModelPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.buildDemo,
      page: BuildDemoPage.new,
      transition: Transition.fadeIn,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.playback,
      page: PlaybackPage.new,
      transition: Transition.fadeIn,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.producers,
      page: ProducersPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.chat,
      page: ProducerChatPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.studios,
      page: StudiosPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.book,
      page: BookStudioPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.confirm,
      page: BookingConfirmPage.new,
      transition: Transition.fadeIn,
      transitionDuration: NaariMotion.sheet,
    ),
    GetPage<void>(
      name: AppRoutes.finalTrack,
      page: FinalTrackPage.new,
      transition: Transition.rightToLeft,
      transitionDuration: NaariMotion.sheet,
    ),
  ];
}
