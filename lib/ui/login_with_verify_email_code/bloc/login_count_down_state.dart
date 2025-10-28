import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_count_down_state.freezed.dart';

@freezed
abstract class LoginCountDownState with _$LoginCountDownState {
  const factory LoginCountDownState({
    @Default(0) int seconds,
  }) = _LoginCountDownState;
}
