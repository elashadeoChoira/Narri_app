import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/auth_options_model.dart';
import 'package:my_new_app/data/models/intro_slide_model.dart';

class AuthRepository {
  const new();

  List<LanguageOptionModel> getLanguages() => NaariSeedData.languages;

  List<IntroSlideModel> getIntroSlides() => NaariSeedData.introSlides;

  List<ExperienceLevelModel> getExperienceLevels() =>
      NaariSeedData.experienceLevels;

  String get demoPhone => NaariSeedData.demoPhone;

  bool verifyOtp(String code) => code == NaariSeedData.demoOtp;
}
