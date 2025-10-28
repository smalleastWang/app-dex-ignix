// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_update_position_collateral_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitUpdatePositionCollateralRequest
    _$SubmitUpdatePositionCollateralRequestFromJson(
            Map<String, dynamic> json) =>
        _SubmitUpdatePositionCollateralRequest(
          positionId: json['position_id'] as String?,
          margin: json['margin'] as String?,
        );

Map<String, dynamic> _$SubmitUpdatePositionCollateralRequestToJson(
        _SubmitUpdatePositionCollateralRequest instance) =>
    <String, dynamic>{
      if (instance.positionId case final value?) 'position_id': value,
      if (instance.margin case final value?) 'margin': value,
    };
