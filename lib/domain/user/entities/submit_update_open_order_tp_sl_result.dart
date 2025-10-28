import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_update_open_order_tp_sl_result.freezed.dart';
part 'submit_update_open_order_tp_sl_result.g.dart';

@freezed
abstract class SubmitUpdateOpenOrderTpSlResult with _$SubmitUpdateOpenOrderTpSlResult {
  const factory SubmitUpdateOpenOrderTpSlResult({
    @JsonKey(name: 'request_id') String? requestId,
    @JsonKey(name: 'account_id') String? accountId,
  }) = _SubmitUpdateOpenOrderTpSlResult;

  factory SubmitUpdateOpenOrderTpSlResult.fromJson(Map<String, Object?> json) =>
      _$SubmitUpdateOpenOrderTpSlResultFromJson(json);
}
