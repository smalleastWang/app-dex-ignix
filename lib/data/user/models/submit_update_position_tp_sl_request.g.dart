// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_update_position_tp_sl_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitUpdatePositionTpSlRequest _$SubmitUpdatePositionTpSlRequestFromJson(
        Map<String, dynamic> json) =>
    _SubmitUpdatePositionTpSlRequest(
      positionId: json['position_id'] as String?,
      tpPrice: json['tp_price'] as String?,
      slPrice: json['sl_price'] as String?,
      size: json['size'] as String?,
      price: json['price'] as String? ?? "0",
      vol: json['vol'] as String? ?? "0",
    );

Map<String, dynamic> _$SubmitUpdatePositionTpSlRequestToJson(
        _SubmitUpdatePositionTpSlRequest instance) =>
    <String, dynamic>{
      if (instance.positionId case final value?) 'position_id': value,
      if (instance.tpPrice case final value?) 'tp_price': value,
      if (instance.slPrice case final value?) 'sl_price': value,
      if (instance.size case final value?) 'size': value,
      if (instance.price case final value?) 'price': value,
      if (instance.vol case final value?) 'vol': value,
    };
