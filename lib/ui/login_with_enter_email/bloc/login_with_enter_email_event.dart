import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_with_enter_email_event.freezed.dart';

@freezed
abstract class LoginWithEnterEmailEvent with _$LoginWithEnterEmailEvent {
  const factory LoginWithEnterEmailEvent.check({required String email}) = Check;

  const factory LoginWithEnterEmailEvent.send({required String email}) = Send;
}
