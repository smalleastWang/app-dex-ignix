// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitOpenOrderRequest _$SubmitOpenOrderRequestFromJson(
        Map<String, dynamic> json) =>
    _SubmitOpenOrderRequest(
      requestId: (json['request_id'] as num).toInt(),
      pairId: json['pair_id'] as String,
      poolId: (json['pool_id'] as num).toInt(),
      coinCode: json['coin_code'] as String,
      orderType: json['order_type'] as String,
      orderWay: (json['order_way'] as num).toInt(),
      marginType: (json['margin_type'] as num).toInt(),
      positionMode: (json['position_mode'] as num).toInt(),
      timeInForce: json['time_in_force'] as String,
      feeMode: (json['fee_mode'] as num).toInt(),
      orderMode: (json['order_mode'] as num).toInt(),
      slPrice: json['sl_price'] as String?,
      tpPrice: json['tp_price'] as String?,
      price: json['price'] as String?,
      vol: json['vol'] as String?,
      leverage: (json['leverage'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SubmitOpenOrderRequestToJson(
        _SubmitOpenOrderRequest instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'pair_id': instance.pairId,
      'pool_id': instance.poolId,
      'coin_code': instance.coinCode,
      'order_type': instance.orderType,
      'order_way': instance.orderWay,
      'margin_type': instance.marginType,
      'position_mode': instance.positionMode,
      'time_in_force': instance.timeInForce,
      'fee_mode': instance.feeMode,
      'order_mode': instance.orderMode,
      if (instance.slPrice case final value?) 'sl_price': value,
      if (instance.tpPrice case final value?) 'tp_price': value,
      if (instance.price case final value?) 'price': value,
      if (instance.vol case final value?) 'vol': value,
      if (instance.leverage case final value?) 'leverage': value,
    };

_SubmitMarketPriceCloseOrderRequest
    _$SubmitMarketPriceCloseOrderRequestFromJson(Map<String, dynamic> json) =>
        _SubmitMarketPriceCloseOrderRequest(
          requestId: (json['request_id'] as num).toInt(),
          pairId: json['pair_id'] as String,
          poolId: (json['pool_id'] as num).toInt(),
          coinCode: json['coin_code'] as String,
          orderType: json['order_type'] as String,
          marginType: (json['margin_type'] as num).toInt(),
          orderWay: (json['order_way'] as num).toInt(),
          size: json['size'] as String,
          positionMode: (json['position_mode'] as num).toInt(),
          positionId: json['position_id'] as String,
        );

Map<String, dynamic> _$SubmitMarketPriceCloseOrderRequestToJson(
        _SubmitMarketPriceCloseOrderRequest instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'pair_id': instance.pairId,
      'pool_id': instance.poolId,
      'coin_code': instance.coinCode,
      'order_type': instance.orderType,
      'margin_type': instance.marginType,
      'order_way': instance.orderWay,
      'size': instance.size,
      'position_mode': instance.positionMode,
      'position_id': instance.positionId,
    };

_SubmitLimitPriceCloseOrderRequest _$SubmitLimitPriceCloseOrderRequestFromJson(
        Map<String, dynamic> json) =>
    _SubmitLimitPriceCloseOrderRequest(
      requestId: (json['request_id'] as num).toInt(),
      pairId: json['pair_id'] as String,
      poolId: (json['pool_id'] as num).toInt(),
      coinCode: json['coin_code'] as String,
      orderType: json['order_type'] as String,
      marginType: (json['margin_type'] as num).toInt(),
      orderWay: (json['order_way'] as num).toInt(),
      positionMode: (json['position_mode'] as num).toInt(),
      orderMode: (json['order_mode'] as num).toInt(),
      price: json['price'] as String?,
      size: json['size'] as String,
    );

Map<String, dynamic> _$SubmitLimitPriceCloseOrderRequestToJson(
        _SubmitLimitPriceCloseOrderRequest instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'pair_id': instance.pairId,
      'pool_id': instance.poolId,
      'coin_code': instance.coinCode,
      'order_type': instance.orderType,
      'margin_type': instance.marginType,
      'order_way': instance.orderWay,
      'position_mode': instance.positionMode,
      'order_mode': instance.orderMode,
      if (instance.price case final value?) 'price': value,
      'size': instance.size,
    };
