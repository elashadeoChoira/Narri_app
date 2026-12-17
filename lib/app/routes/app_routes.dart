/// Named route constants for all naari screens.
abstract final class AppRoutes {
  static const String language = '/language';
  static const String splash = '/splash';
  static const String intro = '/intro';
  static const String welcome = '/welcome';
  static const String name = '/name';
  static const String otp = '/otp';
  static const String experience = '/experience';
  static const String aadhaarGender = '/aadhaar-gender';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String projects = '/projects';
  static const String project = '/project';
  static const String addDemo = '/add-demo';
  static const String lyrics = '/lyrics';
  static const String record = '/record';
  static const String scale = '/scale';
  static const String aiModel = '/ai-model';
  static const String buildDemo = '/build-demo';
  static const String playback = '/playback';
  static const String producers = '/producers';
  static const String chat = '/chat';
  static const String studios = '/studios';
  static const String book = '/book';
  static const String confirm = '/confirm';
  static const String finalTrack = '/final-track';

  /// Routes that are part of the active recording/creation flow
  /// and therefore hide the docked bar and persistent player bar.
  static const Set<String> creationFlowRoutes = {
    addDemo,
    record,
    scale,
    aiModel,
    buildDemo,
    playback,
  };

  /// Routes where the persistent audio player bar is visible
  /// (when no session is docked).
  static const Set<String> playerBarRoutes = {
    projects,
    project,
    producers,
    studios,
    book,
    confirm,
    finalTrack,
    lyrics,
    addDemo,
  };
}
