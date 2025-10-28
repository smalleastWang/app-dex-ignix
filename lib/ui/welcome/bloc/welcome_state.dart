import 'package:freezed_annotation/freezed_annotation.dart';

part 'welcome_state.freezed.dart';

@freezed
abstract class WelcomeState with _$WelcomeState {
  const factory WelcomeState({
    @Default(false) bool isLoading,
    @Default(null) String? failureMessage,
    @Default(null) String? nonce,
  }) = _WelcomeState;
}