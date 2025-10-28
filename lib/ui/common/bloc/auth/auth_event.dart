import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.loadLoginStatus() = LoadLoginStatus;

  const factory AuthEvent.login() = Login;

  const factory AuthEvent.logout() = Logout;

  const factory AuthEvent.tokenInvalid() = TokenInvalid;
}
