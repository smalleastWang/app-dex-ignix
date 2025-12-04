import 'package:freezed_annotation/freezed_annotation.dart';

part 'innovation_state.freezed.dart';

@freezed
abstract class InnovationState with _$InnovationState {
  const factory InnovationState({
    @Default("") String pairId,
    @Default(false) bool isShowAlert,
    @Default(false) bool isDontShowAgain,
  }) = _InnovationState;
}
