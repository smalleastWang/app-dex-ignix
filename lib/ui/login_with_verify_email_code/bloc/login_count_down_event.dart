import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_count_down_event.freezed.dart';

@freezed
abstract class LoginCountDownEvent with _$LoginCountDownEvent {
  const factory LoginCountDownEvent.startCountdown() = StartCountdown;
}
