import 'package:bloc/bloc.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_event.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  new({required this._repository}) : super(const AuthState()) {
    on<AuthLanguageSelected>(_onLanguageSelected);
    on<AuthIntroIndexChanged>(_onIntroIndexChanged);
    on<AuthAgreeSignupToggled>(_onAgreeSignupToggled);
    on<AuthNameChanged>(_onNameChanged);
    on<AuthPhoneChanged>(_onPhoneChanged);
    on<AuthCityChanged>(_onCityChanged);
    on<AuthOtpChanged>(_onOtpChanged);
    on<AuthOtpResent>(_onOtpResent);
    on<AuthOtpVerified>(_onOtpVerified);
    on<AuthExperienceSelected>(_onExperienceSelected);
    on<AuthSignInBypassed>(_onSignInBypassed);
    on<AuthReset>(_onReset);
  }

  final AuthRepository _repository;

  void _onLanguageSelected(
    AuthLanguageSelected event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(language: event.language));
  }

  void _onIntroIndexChanged(
    AuthIntroIndexChanged event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(introIndex: event.index.clamp(0, 2)));
  }

  void _onAgreeSignupToggled(
    AuthAgreeSignupToggled event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(agreeSignup: !state.agreeSignup));
  }

  void _onNameChanged(AuthNameChanged event, Emitter<AuthState> emit) {
    emit(state.copyWith(name: event.name));
  }

  void _onPhoneChanged(AuthPhoneChanged event, Emitter<AuthState> emit) {
    emit(state.copyWith(phone: event.phone));
  }

  void _onCityChanged(AuthCityChanged event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        city: event.city,
        cityLatitude: event.latitude,
        cityLongitude: event.longitude,
        clearCityCoordinates: event.latitude == null || event.longitude == null,
      ),
    );
  }

  void _onOtpChanged(AuthOtpChanged event, Emitter<AuthState> emit) {
    final digitsOnly = event.otp.replaceAll(RegExp(r'\D'), '');
    final clipped = digitsOnly.length > 6
        ? digitsOnly.substring(0, 6)
        : digitsOnly;
    emit(state.copyWith(otp: clipped, otpError: false, otpVerified: false));
  }

  void _onOtpResent(AuthOtpResent event, Emitter<AuthState> emit) {
    emit(state.copyWith(otp: '', otpError: false, otpVerified: false));
  }

  void _onOtpVerified(AuthOtpVerified event, Emitter<AuthState> emit) {
    if (_repository.verifyOtp(state.otp)) {
      emit(state.copyWith(otpError: false, otpVerified: true));
    } else {
      emit(state.copyWith(otpError: true, otpVerified: false));
    }
  }

  void _onExperienceSelected(
    AuthExperienceSelected event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(experienceLevel: event.level));
  }

  void _onSignInBypassed(AuthSignInBypassed event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        name: state.name.isEmpty ? 'Priya' : state.name,
        city: state.city.isEmpty ? 'Indore' : state.city,
        experienceLevel: state.experienceLevel ?? 'I sing',
      ),
    );
  }

  void _onReset(AuthReset event, Emitter<AuthState> emit) {
    emit(const AuthState());
  }
}
