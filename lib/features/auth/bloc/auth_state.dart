import 'package:equatable/equatable.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';

class AuthState extends Equatable {
  const new({
    this.language = 'English',
    this.introIndex = 0,
    this.agreeSignup = false,
    this.name = '',
    this.city = '',
    this.cityLatitude,
    this.cityLongitude,
    this.phone = NaariSeedData.demoPhone,
    this.otp = '',
    this.otpError = false,
    this.otpVerified = false,
    this.experienceLevel,
  });

  final String language;
  final int introIndex;
  final bool agreeSignup;
  final String name;
  final String city;
  final double? cityLatitude;
  final double? cityLongitude;
  final String phone;
  final String otp;
  final bool otpError;
  final bool otpVerified;
  final String? experienceLevel;

  String get firstName {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'Priya';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  String get displayName {
    final trimmed = name.trim();
    return trimmed.isEmpty ? 'Priya' : trimmed;
  }

  String get displayCity {
    final trimmed = city.trim();
    return trimmed.isEmpty ? 'Indore' : trimmed;
  }

  bool get isOtpComplete => otp.length == 6;

  AuthState copyWith({
    String? language,
    int? introIndex,
    bool? agreeSignup,
    String? name,
    String? city,
    double? cityLatitude,
    double? cityLongitude,
    bool clearCityCoordinates = false,
    String? phone,
    String? otp,
    bool? otpError,
    bool? otpVerified,
    String? experienceLevel,
    bool clearExperience = false,
  }) {
    return AuthState(
      language: language ?? this.language,
      introIndex: introIndex ?? this.introIndex,
      agreeSignup: agreeSignup ?? this.agreeSignup,
      name: name ?? this.name,
      city: city ?? this.city,
      cityLatitude: clearCityCoordinates
          ? null
          : (cityLatitude ?? this.cityLatitude),
      cityLongitude: clearCityCoordinates
          ? null
          : (cityLongitude ?? this.cityLongitude),
      phone: phone ?? this.phone,
      otp: otp ?? this.otp,
      otpError: otpError ?? this.otpError,
      otpVerified: otpVerified ?? this.otpVerified,
      experienceLevel: clearExperience
          ? null
          : (experienceLevel ?? this.experienceLevel),
    );
  }

  @override
  List<Object?> get props => [
    language,
    introIndex,
    agreeSignup,
    name,
    city,
    cityLatitude,
    cityLongitude,
    phone,
    otp,
    otpError,
    otpVerified,
    experienceLevel,
  ];
}
