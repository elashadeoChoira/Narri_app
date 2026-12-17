import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const new();

  @override
  List<Object?> get props => [];
}

final class AuthLanguageSelected extends AuthEvent {
  const new(this.language);
  final String language;

  @override
  List<Object?> get props => [language];
}

final class AuthIntroIndexChanged extends AuthEvent {
  const new(this.index);
  final int index;

  @override
  List<Object?> get props => [index];
}

final class AuthAgreeSignupToggled extends AuthEvent {
  const new();
}

final class AuthNameChanged extends AuthEvent {
  const new(this.name);
  final String name;

  @override
  List<Object?> get props => [name];
}

final class AuthPhoneChanged extends AuthEvent {
  const new(this.phone);
  final String phone;

  @override
  List<Object?> get props => [phone];
}

final class AuthCityChanged extends AuthEvent {
  const new(this.city, {this.latitude, this.longitude});
  final String city;
  final double? latitude;
  final double? longitude;

  @override
  List<Object?> get props => [city, latitude, longitude];
}

final class AuthOtpChanged extends AuthEvent {
  const new(this.otp);
  final String otp;

  @override
  List<Object?> get props => [otp];
}

final class AuthOtpResent extends AuthEvent {
  const new();
}

final class AuthOtpVerified extends AuthEvent {
  const new();
}

final class AuthExperienceSelected extends AuthEvent {
  const new(this.level);
  final String level;

  @override
  List<Object?> get props => [level];
}

final class AuthSignInBypassed extends AuthEvent {
  const new();
}

final class AuthReset extends AuthEvent {
  const new();
}
