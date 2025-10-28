import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_with_enter_email_state.freezed.dart';

@freezed
abstract class LoginWithEnterEmailState with _$LoginWithEnterEmailState {
  const factory LoginWithEnterEmailState.initial() = Initial;

  const factory LoginWithEnterEmailState.validEmail(String email) = ValidEmail;

  const factory LoginWithEnterEmailState.invalidEmail() = InvalidEmail;

  const factory LoginWithEnterEmailState.sentCode(String email) = SentCode;

  const factory LoginWithEnterEmailState.sentEmailFailure() = SentEmailFailure;
}
