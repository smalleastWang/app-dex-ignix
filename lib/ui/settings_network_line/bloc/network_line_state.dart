import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_line_state.freezed.dart';

@freezed
abstract class NetworkLineState with _$NetworkLineState {
  const factory NetworkLineState({
    @Default("") String url,
    @Default(1) int index,
    @Default([]) List<String> list,
    @Default([]) List<String> delayList,
    @Default(false) bool isAutoSwitched,
  }) = _NetworkLineState;
}
