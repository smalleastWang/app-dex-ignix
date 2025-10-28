import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_update_position_collateral_result.freezed.dart';
part 'submit_update_position_collateral_result.g.dart';

@freezed
abstract class SubmitUpdatePositionCollateralResult with _$SubmitUpdatePositionCollateralResult {
  const factory SubmitUpdatePositionCollateralResult({
    @JsonKey(name: 'request_id') String? requestId,
    @JsonKey(name: 'account_id') String? accountId,
  }) = _SubmitUpdatePositionCollateralResult;

  factory SubmitUpdatePositionCollateralResult.fromJson(Map<String, Object?> json) =>
      _$SubmitUpdatePositionCollateralResultFromJson(json);
}
