part of 'teller_auth_cubit.dart';

@freezed
class TellerAuthState with _$TellerAuthState {
  const factory TellerAuthState.ready({
    required AuthMethod method,
    required String username,
    required String password,
    required String phoneOrEmail,
    required String otp,
    required String ssoProvider,
    required String ssoToken,
  }) = _Ready;

  const factory TellerAuthState.loading() = _Loading;

  const factory TellerAuthState.success({required AuthSessionModel session}) =
      _Success;

  const factory TellerAuthState.error({required String message}) = _Error;
}
