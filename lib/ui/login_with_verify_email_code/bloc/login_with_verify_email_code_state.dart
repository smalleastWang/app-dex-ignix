import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_with_verify_email_code_state.freezed.dart';

@freezed
abstract class LoginWithVerifyEmailCodeState with _$LoginWithVerifyEmailCodeState {
  const factory LoginWithVerifyEmailCodeState.initial() = Initial;

  const factory LoginWithVerifyEmailCodeState.sentCode(String email) = SentCode;

  const factory LoginWithVerifyEmailCodeState.sentEmailFailure() = SentEmailFailure;

  const factory LoginWithVerifyEmailCodeState.verifying() = Verifying;

  const factory LoginWithVerifyEmailCodeState.verifyEmailFailure(String message) = VerifyEmailFailure;

  const factory LoginWithVerifyEmailCodeState.loginFailure(String message) = LoginFailure;

  const factory LoginWithVerifyEmailCodeState.loginSuccess() = LoginSuccess;
}
