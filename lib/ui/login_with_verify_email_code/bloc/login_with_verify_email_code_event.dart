import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_with_verify_email_code_event.freezed.dart';

@freezed
abstract class LoginWithVerifyEmailCodeEvent with _$LoginWithVerifyEmailCodeEvent {
  const factory LoginWithVerifyEmailCodeEvent.send({required String email}) = Send;

  const factory LoginWithVerifyEmailCodeEvent.verify({required String email, required String pin}) = Verify;
}
