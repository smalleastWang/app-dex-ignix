import 'package:freezed_annotation/freezed_annotation.dart';

part 'welcome_event.freezed.dart';

@freezed
class WelcomeEvent with _$WelcomeEvent {
  const factory WelcomeEvent.initialize({required Uri uri}) = Initialize;

  const factory WelcomeEvent.nonce({required String address}) = Nonce;

  const factory WelcomeEvent.login({required String address, required String signature}) = Login;

  const factory WelcomeEvent.loginSuccess() = LoginSuccess;

  const factory WelcomeEvent.failureMessage({required String failureMessage}) = FailureMessage;
}
