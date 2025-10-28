import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_update_position_collateral_request.freezed.dart';
part 'submit_update_position_collateral_request.g.dart';

@freezed
abstract class SubmitUpdatePositionCollateralRequest with _$SubmitUpdatePositionCollateralRequest {
  @JsonSerializable(includeIfNull: false)
  const factory SubmitUpdatePositionCollateralRequest({
    @JsonKey(name: 'position_id') String? positionId,
    @JsonKey(name: 'margin') String? margin,
  }) = _SubmitUpdatePositionCollateralRequest;

  factory SubmitUpdatePositionCollateralRequest.fromJson(Map<String, Object?> json) =>
      _$SubmitUpdatePositionCollateralRequestFromJson(json);
}
