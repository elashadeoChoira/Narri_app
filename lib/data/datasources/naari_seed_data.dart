import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/data/models/ai_model_option.dart';
import 'package:my_new_app/data/models/auth_options_model.dart';
import 'package:my_new_app/data/models/chat_message_model.dart';
import 'package:my_new_app/data/models/intro_slide_model.dart';
import 'package:my_new_app/data/models/producer_model.dart';
import 'package:my_new_app/data/models/project_model.dart';
import 'package:my_new_app/data/models/stage_info_model.dart';
import 'package:my_new_app/data/models/studio_model.dart';

class ScriptStep {
  const new({
    required this.sender,
    required this.type,
    required this.delayMs,
    this.dayOffset,
    this.text = '',
    this.duration = '',
    this.versionLabel = '',
    this.versionNote = '',
    this.unlocksStudio = false,
    this.feedbackKind,
    this.advanceStage,
    this.isMastered = false,
  });

  final ChatSender sender;
  final ChatMessageType type;
  final int delayMs;
  final int? dayOffset;
  final String text;
  final String duration;
  final String versionLabel;
  final String versionNote;
  final bool unlocksStudio;
  final FeedbackKind? feedbackKind;
  final int? advanceStage;
  final bool isMastered;
}

class RecentRecordingFile {
  const new({required this.name, required this.meta, required this.duration});

  final String name;
  final String meta;
  final String duration;
}

class BookingDayOption {
  const new({
    required this.dayOfWeek,
    required this.dayNumber,
    required this.fullLabel,
  });

  final String dayOfWeek;
  final String dayNumber;
  final String fullLabel;
}

class UpiMethodOption {
  const new({required this.label, required this.isQr});

  final String label;
  final bool isQr;
}

/// Exact seed data, copy, and simulated conversation scripts from the handoff.
abstract final class NaariSeedData {
  static const String demoPhone = '+91 98260 41732';
  static const String demoOtp = '482913';
  static const String upiVpa = 'choira.studios@okhdfcbank';
  static const String bookingReferenceId = 'CHR-IND-04417';

  static const List<String> roots = [
    'C',
    'C#',
    'D',
    'D#',
    'E',
    'F',
    'F#',
    'G',
    'G#',
    'A',
    'A#',
    'B',
  ];

  static const List<LanguageOptionModel> languages = [
    LanguageOptionModel(
      name: 'English',
      nativeLabel: 'English',
      statusLabel: 'Selected',
      isDisabled: false,
    ),
    LanguageOptionModel(
      name: 'Hindi',
      nativeLabel: 'हिन्दी',
      statusLabel: 'Coming soon',
      isDisabled: true,
    ),
    LanguageOptionModel(
      name: 'Tamil',
      nativeLabel: 'தமிழ்',
      statusLabel: 'Coming soon',
      isDisabled: true,
    ),
    LanguageOptionModel(
      name: 'Telugu',
      nativeLabel: 'తెలుగు',
      statusLabel: 'Coming soon',
      isDisabled: true,
    ),
    LanguageOptionModel(
      name: 'Bengali',
      nativeLabel: 'বাংলা',
      statusLabel: 'Coming soon',
      isDisabled: true,
    ),
    LanguageOptionModel(
      name: 'Marathi',
      nativeLabel: 'मराठी',
      statusLabel: 'Coming soon',
      isDisabled: true,
    ),
  ];

  static const List<ExperienceLevelModel> experienceLevels = [
    ExperienceLevelModel(
      label: 'Beginner',
      subtitle: "I've never recorded anything",
    ),
    ExperienceLevelModel(
      label: 'I sing',
      subtitle: 'At home, for family and friends',
    ),
    ExperienceLevelModel(
      label: 'I perform live',
      subtitle: 'Stage, college fests, weddings',
    ),
  ];

  static const List<IntroSlideModel> introSlides = [
    IntroSlideModel(
      index: 0,
      eyebrow: 'Step one',
      title: 'Sing. Just ]',
      body:
          'Record a full song — up to 4 minutes — in the app, or '
          'upload a voice note. No music, no studio; your phone mic '
          'is enough.',
      bgColor: NaariColors.blue,
      eyebrowColor: NaariColors.blue,
    ),
    IntroSlideModel(
      index: 1,
      eyebrow: 'Step two',
      title: 'We build the song around you.',
      body:
          'AI lays down the music under your voice. Then a real '
          'producer refines it with you, and you record the final take '
          'at a Choira studio near you.',
      bgColor: NaariColors.ink1,
      eyebrowColor: NaariColors.crimson,
    ),
    IntroSlideModel(
      index: 2,
      eyebrow: 'Step three',
      title: 'Her voice to the world.',
      body:
          'Your finished track goes to Universal Music India A&R. '
          'You see every step, and the moment you are shortlisted.',
      bgColor: NaariColors.crimson,
      eyebrowColor: NaariColors.crimson,
    ),
  ];

  static const List<ProducerModel> producers = [
    ProducerModel(
      id: 'ay',
      km: 590,
      region: 'West',
      name: 'Ayesha Rao',
      initials: 'AR',
      city: 'Mumbai · 8 yrs',
      avatarBg: NaariColors.crimson,
      matchLabel: 'Best match',
      credits:
          'Arranger, 14 indie releases\nStrings + folk-pop · Dm, Am specialist',
      langs: ['Hindi', 'Marathi', 'English'],
    ),
    ProducerModel(
      id: 'ar',
      km: 590,
      region: 'West',
      name: 'Arjun Mehta',
      initials: 'AM',
      city: 'Pune · 11 yrs',
      avatarBg: NaariColors.blue,
      matchLabel: 'Good match',
      credits: 'Producer, film + indie\nSemi-classical, ghazal, acoustic',
      langs: ['Hindi', 'Bengali', 'English'],
    ),
    ProducerModel(
      id: 'sh',
      km: 1470,
      region: 'South',
      name: 'Shreya Menon',
      initials: 'SM',
      city: 'Chennai · 6 yrs',
      avatarBg: NaariColors.ink1,
      matchLabel: 'Good match',
      credits: 'Electronic + Carnatic fusion\nVocal production, harmony stacks',
      langs: ['Tamil', 'Telugu', 'English'],
    ),
    ProducerModel(
      id: 'ro',
      km: 1320,
      region: 'South',
      name: 'Rohan Iyer',
      initials: 'RI',
      city: 'Bengaluru · 9 yrs',
      avatarBg: NaariColors.ink3,
      matchLabel: 'Good match',
      credits:
          'Songwriter-producer, 20+ singles\n'
          'Pop, R&B, lo-fi · lyric co-writing',
      langs: ['Kannada', 'Hindi', 'English'],
    ),
  ];

  static const List<AiModelOption> aiModels = [
    AiModelOption(
      id: 'oasis',
      name: 'Oasis 3',
      hint:
          'Builds a full band around your melody and follows your '
          'phrasing closely.',
      bestFor: 'film-style songs, strings, warm acoustic',
      isRecommended: true,
    ),
    AiModelOption(
      id: 'eleven',
      name: 'ElevenLabs',
      hint:
          'Voice-first. Cleans up room noise and stacks natural '
          'harmonies from your own voice.',
      bestFor: 'vocal clarity, harmonies, doubling',
    ),
    AiModelOption(
      id: 'beatoven',
      name: 'Beatoven Maestro',
      hint:
          'Writes to a mood rather than a beat — cinematic, spacious backing.',
      bestFor: 'ambient, cinematic, ghazal-style pads',
    ),
    AiModelOption(
      id: 'tuney',
      name: 'Tuney',
      hint:
          'Every section stays editable — move the chorus, shorten '
          'a verse, change the ending.',
      bestFor: 'restructuring, alternate versions',
    ),
    AiModelOption(
      id: 'soundful',
      name: 'Soundful',
      hint: 'Fast, punchy beats. Ready in seconds, tuned to your BPM.',
      bestFor: 'pop, electronic, hip-hop loops',
    ),
  ];

  static const List<String> moods = [
    'Longing',
    'Hopeful',
    'Playful',
    'Heartbreak',
    'Celebration',
  ];

  static String generateLyrics(String theme, String mood) {
    final t = theme.trim().isEmpty ? 'the road back home' : theme.trim();
    return switch (mood) {
      'Longing' =>
        'Verse 1\n'
            "The streetlights here don't know my name,\n"
            'they flicker like the ones back home.\n'
            'I carry $t in my pocket,\n'
            'a small warm coin I never spend.\n\n'
            'Chorus\n'
            'Call me when the rain begins,\n'
            "I'll sing it back across the miles.\n"
            'Every note I send is a door,\n'
            'leave it open, leave it open.\n\n'
            'Verse 2\n'
            "My mother's radio still hums at six,\n"
            'the kettle keeps its patient time.\n'
            'I learned my scale from kitchen walls,\n'
            'now the whole world is my room.',
      'Hopeful' =>
        'Verse 1\n'
            'Morning comes in slow and gold,\n'
            'over rooftops, over $t.\n'
            "I've been quiet for so long,\n"
            'today the quiet turns to song.\n\n'
            'Chorus\n'
            'Let it out, let it rise,\n'
            "there's a sky that fits my voice.\n"
            'Small-town girl, wide-open road,\n'
            'her voice to the world.\n\n'
            'Verse 2\n'
            'Every no I ever heard\n'
            'is a stone I built a step from.\n'
            'Look how far the stairs go now,\n'
            "look who's standing at the top.",
      'Playful' =>
        'Verse 1\n'
            'Two cups of chai and a borrowed beat,\n'
            '$t on repeat.\n'
            'Auto-rickshaw, half past nine,\n'
            'humming something almost mine.\n\n'
            'Chorus\n'
            "Hey, hey, don't slow me down,\n"
            "I've got a tune for this whole town.\n"
            'Clap once if you feel it too,\n'
            "clap twice, I'll sing it for you.",
      'Heartbreak' =>
        'Verse 1\n'
            'You left the fan on when you left,\n'
            'it still turns like nothing changed.\n'
            'I keep $t in a drawer\n'
            'with the songs I wrote for you.\n\n'
            'Chorus\n'
            "I'm not asking you to stay,\n"
            "I'm asking my voice to hold.\n"
            "One more line and I'll be fine,\n"
            'one more line, then I let go.',
      'Celebration' =>
        'Verse 1\n'
            'Ring the bells on every street,\n'
            'drums are speaking, hands are feet.\n'
            '$t is finally here,\n'
            'say it loud so the whole town hears.\n\n'
            'Chorus\n'
            'This is ours, this is now,\n'
            'lift your voice and show them how.\n'
            'From the courtyard to the stars,\n'
            'every light tonight is ours.',
      _ => '',
    };
  }

  static const List<ProjectModel> savedProjects = [
    ProjectModel(
      id: 'p2',
      title: 'Saawan',
      meta: 'C major · 84 BPM · 2:31',
      stage: 6,
      artBg: NaariColors.blue,
      versions: 3,
    ),
    ProjectModel(
      id: 'p3',
      title: 'Khwaab',
      meta: 'A minor · 96 BPM · 3:02',
      stage: 2,
      artBg: NaariColors.ink1,
      versions: 1,
    ),
  ];

  static const List<StudioModel> studios = [
    StudioModel(
      id: 'a',
      name: 'Choira Studio Vijay Nagar',
      shortName: 'Vijay Nagar',
      address: 'Scheme 54, Vijay Nagar, Indore',
      distance: '2.4 km',
      hourlyRate: 800,
      meta: 'Neumann U87 · 2 rooms · ★ 4.9',
      pinXFraction: 0.62,
      pinYFraction: 0.34,
    ),
    StudioModel(
      id: 'b',
      name: 'Raag Records',
      shortName: 'Raag',
      address: 'Old Palasia, Indore',
      distance: '4.1 km',
      hourlyRate: 650,
      meta: 'Vocal booth · Engineer on site · ★ 4.8',
      pinXFraction: 0.30,
      pinYFraction: 0.50,
    ),
    StudioModel(
      id: 'c',
      name: 'Studio 56 Bhawarkua',
      shortName: 'Studio 56',
      address: 'Bhawarkua Main Rd, Indore',
      distance: '6.8 km',
      hourlyRate: 1000,
      meta: 'Live room · Grand piano · ★ 4.7',
      pinXFraction: 0.74,
      pinYFraction: 0.78,
    ),
  ];

  static const List<StageInfoModel> stages = [
    StageInfoModel(
      stepNumber: 1,
      label: 'Demo created',
      subtitle: 'Your voice, with a full demo built around it',
      route: AppRoutes.addDemo,
    ),
    StageInfoModel(
      stepNumber: 2,
      label: 'Sent to producer',
      subtitle: 'A human producer listens and replies',
      route: AppRoutes.producers,
    ),
    StageInfoModel(
      stepNumber: 3,
      label: 'In production',
      subtitle: 'Producer refines the arrangement with you',
      route: AppRoutes.chat,
    ),
    StageInfoModel(
      stepNumber: 4,
      label: 'Studio recorded',
      subtitle: 'Final take at a Choira studio near you',
      route: AppRoutes.studios,
    ),
    StageInfoModel(
      stepNumber: 5,
      label: 'Submitted to A&R',
      subtitle: 'Your track goes to Universal Music India',
      route: AppRoutes.finalTrack,
    ),
    StageInfoModel(
      stepNumber: 6,
      label: 'A&R reviewing',
      subtitle: 'The team is listening',
      route: AppRoutes.finalTrack,
    ),
    StageInfoModel(
      stepNumber: 7,
      label: 'Shortlisted',
      subtitle: 'Picked for the next round',
      route: AppRoutes.finalTrack,
    ),
  ];

  static const List<String> promptChips = [
    'Acoustic',
    'Filmy strings',
    'Tabla + guitar',
    'Lo-fi',
    'Big chorus',
    'Just my voice',
  ];

  static const List<String> repromptChips = [
    'Softer',
    'More tabla',
    'Slower',
    'Bigger chorus',
  ];

  static const List<String> buildSteps = [
    'Listening to your voice',
    'Finding the chords under your melody',
    'Laying down rhythm',
    'Adding bass, keys and strings',
    'Mixing your voice on top',
  ];

  static const List<RecentRecordingFile> recentRecordings = [
    RecentRecordingFile(
      name: 'Voice 014.m4a',
      meta: 'Today · Recorder',
      duration: '1:52',
    ),
    RecentRecordingFile(
      name: 'WhatsApp Audio 2026-09-03.opus',
      meta: 'Yesterday · WhatsApp',
      duration: '0:47',
    ),
    RecentRecordingFile(
      name: 'riyaz morning.mp3',
      meta: '2 Sep · Files',
      duration: '3:10',
    ),
  ];

  static const List<(String, int)> bpmPresets = [
    ('Slow', 70),
    ('Medium', 90),
    ('Upbeat', 110),
    ('Fast', 130),
  ];

  static const List<(String, int)> prodFlowSteps = [
    ('Demo', 2),
    ('Producer', 3),
    ('Studio', 4),
    ('Mix', 5),
    ('Master', 5),
    ('A&R', 6),
  ];

  static const String engineerName = 'Dev Kulkarni';
  static const String engineerInitials = 'DK';
  static const String engineerRole = 'Mix & master engineer';

  static const List<StudioTakeItem> studioTakes = [
    StudioTakeItem(
      name: 'Take 1',
      note: 'Full song · first pass',
      duration: '3:26',
    ),
    StudioTakeItem(
      name: 'Take 2',
      note: 'Full song · softer intro',
      duration: '3:22',
    ),
    StudioTakeItem(
      name: 'Take 3',
      note: 'Full song · keeper',
      duration: '3:24',
    ),
  ];

  static const Map<FeedbackKind, List<String>> feedbackSuggestions = {
    FeedbackKind.arrangement: [
      'Bigger chorus',
      'Softer intro',
      'Fewer instruments',
      'More tabla',
      'Slower',
    ],
    FeedbackKind.mix: [
      'Vocals louder',
      'Less reverb',
      'More low end',
      'Brighter top',
      'Wider chorus',
    ],
    FeedbackKind.master: [
      'Louder overall',
      'Softer ending',
      'Keep more dynamics',
      'Warmer',
    ],
  };

  static const List<BookingDayOption> bookingDays = [
    BookingDayOption(
      dayOfWeek: 'Thu',
      dayNumber: '12',
      fullLabel: 'Thu 12 Sep',
    ),
    BookingDayOption(
      dayOfWeek: 'Fri',
      dayNumber: '13',
      fullLabel: 'Fri 13 Sep',
    ),
    BookingDayOption(
      dayOfWeek: 'Sat',
      dayNumber: '14',
      fullLabel: 'Sat 14 Sep',
    ),
    BookingDayOption(
      dayOfWeek: 'Sun',
      dayNumber: '15',
      fullLabel: 'Sun 15 Sep',
    ),
  ];

  static const List<String> bookingSlots = ['10:00', '14:00', '18:00'];

  static const List<UpiMethodOption> upiMethods = [
    UpiMethodOption(label: 'GPay', isQr: false),
    UpiMethodOption(label: 'PhonePe', isQr: false),
    UpiMethodOption(label: 'Paytm', isQr: false),
    UpiMethodOption(label: 'Other', isQr: true),
  ];

  static const List<ScriptStep> initialChatScript = [
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text:
          'Got it, {n}. Your voice sits so naturally in {s} — '
          'I love how you hold the long notes.',
      delayMs: 2200,
      dayOffset: 0,
    ),
    ScriptStep(
      sender: ChatSender.singer,
      type: ChatMessageType.text,
      text: 'Thank you. Take the time you need.',
      delayMs: 1600,
      dayOffset: 0,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text: "Five days for the first arrangement. I'll send notes as I go.",
      delayMs: 2000,
      dayOffset: 0,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.timeline,
      delayMs: 1600,
      dayOffset: 0,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.voice,
      duration: '0:42',
      delayMs: 2800,
      dayOffset: 1,
    ),
    ScriptStep(
      sender: ChatSender.singer,
      type: ChatMessageType.text,
      text: 'The tabla idea sounds right. Please keep the second verse bare.',
      delayMs: 2000,
      dayOffset: 1,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text: 'Day 3 — tabla and a string line are down. First version tomorrow.',
      delayMs: 2600,
      dayOffset: 3,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.version,
      versionLabel: 'v1 arrangement',
      versionNote: 'Day 5 · first full arrangement',
      duration: '2:48',
      delayMs: 3000,
      dayOffset: 5,
    ),
    ScriptStep(
      sender: ChatSender.singer,
      type: ChatMessageType.text,
      text: 'Hearing my voice with a band is unreal.',
      delayMs: 2000,
      dayOffset: 5,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text: 'Tell me what to change. If this is the one, we book the studio.',
      delayMs: 2000,
      dayOffset: 5,
      feedbackKind: FeedbackKind.arrangement,
    ),
  ];

  static List<ScriptStep> revisionScript(int round, int baseDay) => [
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text: 'On it. Two days for this round.',
      delayMs: 1800,
      dayOffset: baseDay,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.version,
      versionLabel: 'v$round revision',
      versionNote: 'Day ${baseDay + 2} · your changes in',
      duration: '2:52',
      delayMs: 3000,
      dayOffset: baseDay + 2,
    ),
    ScriptStep(
      sender: ChatSender.singer,
      type: ChatMessageType.text,
      text: 'That is much closer to what I hear in my head.',
      delayMs: 2000,
      dayOffset: baseDay + 2,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text: 'Another round, or shall we lock it and book the studio?',
      delayMs: 2000,
      dayOffset: baseDay + 2,
      feedbackKind: FeedbackKind.arrangement,
    ),
  ];

  static const List<ScriptStep> approveArrangementScript = [
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text:
          'Locked. Now the real take — book a studio near you '
          "and I'll join the session remotely.",
      delayMs: 2200,
      unlocksStudio: true,
    ),
  ];

  static List<ScriptStep> postStudioScript(int baseDay) => [
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text: 'Your studio take came through — the tone is beautiful.',
      delayMs: 2000,
      dayOffset: baseDay,
      advanceStage: 5,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.files,
      delayMs: 2200,
      dayOffset: baseDay,
    ),
    ScriptStep(
      sender: ChatSender.singer,
      type: ChatMessageType.text,
      text: 'Take 3 felt the best to me.',
      delayMs: 2000,
      dayOffset: baseDay,
    ),
    ScriptStep(
      sender: ChatSender.producer,
      type: ChatMessageType.text,
      text:
          "Same here. Mixing is not my desk — I'm adding Dev, our "
          'mix and master engineer.',
      delayMs: 2400,
      dayOffset: baseDay,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.text,
      text:
          "Hi {n}, Dev here. I'll mix take 3 and send it in two days. "
          'Tell me what you want your voice to feel like.',
      delayMs: 2600,
      dayOffset: baseDay + 1,
    ),
    ScriptStep(
      sender: ChatSender.singer,
      type: ChatMessageType.text,
      text: 'Close and warm. I want the words to sit in front.',
      delayMs: 2000,
      dayOffset: baseDay + 1,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.version,
      versionLabel: 'mix v1',
      versionNote: 'Day ${baseDay + 3} · studio vocal, rough mix',
      duration: '3:20',
      delayMs: 3000,
      dayOffset: baseDay + 3,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.text,
      text:
          'Your voice is forward, low end cleaned. Any notes '
          'before I master it?',
      delayMs: 2200,
      dayOffset: baseDay + 3,
      feedbackKind: FeedbackKind.mix,
    ),
  ];

  static List<ScriptStep> mixRevisionScript(int round, int baseDay) => [
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.text,
      text: 'Noted. One day for this mix pass.',
      delayMs: 1800,
      dayOffset: baseDay,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.version,
      versionLabel: 'mix v$round',
      versionNote: 'Day ${baseDay + 1} · your notes in',
      duration: '3:20',
      delayMs: 3000,
      dayOffset: baseDay + 1,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.text,
      text: "Better? Approve it and I'll master.",
      delayMs: 2000,
      dayOffset: baseDay + 1,
      feedbackKind: FeedbackKind.mix,
    ),
  ];

  static List<ScriptStep> masterScript(int baseDay) => [
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.text,
      text: 'Mastering now — loudness, balance, the last bit of polish.',
      delayMs: 2000,
      dayOffset: baseDay,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.version,
      versionLabel: 'master v1',
      versionNote: 'Day ${baseDay + 2} · mixed and mastered',
      duration: '3:24',
      delayMs: 3000,
      dayOffset: baseDay + 2,
      isMastered: true,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.text,
      text:
          'This is release level. Approve it and it goes to A&R as your final.',
      delayMs: 2200,
      dayOffset: baseDay + 2,
      feedbackKind: FeedbackKind.master,
    ),
  ];

  static List<ScriptStep> masterRevisionScript(int round, int baseDay) => [
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.text,
      text: 'Fair. One more master pass.',
      delayMs: 1800,
      dayOffset: baseDay,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.version,
      versionLabel: 'master v$round',
      versionNote: 'Day ${baseDay + 1} · revised master',
      duration: '3:24',
      delayMs: 3000,
      dayOffset: baseDay + 1,
      isMastered: true,
    ),
    ScriptStep(
      sender: ChatSender.engineer,
      type: ChatMessageType.text,
      text: 'How does that sit?',
      delayMs: 2000,
      dayOffset: baseDay + 1,
      feedbackKind: FeedbackKind.master,
    ),
  ];
}
