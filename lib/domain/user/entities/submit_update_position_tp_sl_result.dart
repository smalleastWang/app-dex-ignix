import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_update_position_tp_sl_result.freezed.dart';
part 'submit_update_position_tp_sl_result.g.dart';

@freezed
abstract class SubmitUpdatePositionTpSlResult with _$SubmitUpdatePositionTpSlResult {
  const factory SubmitUpdatePositionTpSlResult({
    @JsonKey(name: 'request_id') String? requestId,
    @JsonKey(name: 'account_id') String? accountId,
  }) = _SubmitUpdatePositionTpSlResult;

  factory SubmitUpdatePositionTpSlResult.fromJson(Map<String, Object?> json) =>
      _$SubmitUpdatePositionTpSlResultFromJson(json);
}
