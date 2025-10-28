import 'package:freezed_annotation/freezed_annotation.dart';

part 'position_item.freezed.dart';
part 'position_item.g.dart';

@freezed
abstract class PositionItem with _$PositionItem {
  const PositionItem._();
  const factory PositionItem({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'pool_id') int? poolId,
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'symbol') String? symbol,
    @JsonKey(name: 'pair_logo') String? pairLogo,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'coin_logo') String? coinLogo,
    @JsonKey(name: 'side') int? side,
    @JsonKey(name: 'hold_size') String? holdSize,
    @JsonKey(name: 'hold_av') String? holdAv,
    @JsonKey(name: 'fee_mode') int? feeMode,
    @JsonKey(name: 'margin_type') int? marginType,
    @JsonKey(name: 'im') String? im,
    @JsonKey(name: 'em') String? em,
    @JsonKey(name: 'leverage') String? leverage,
    @JsonKey(name: 'liq_price') String? liqPrice,
    @JsonKey(name: 'tp_price') String? tpPrice,
    @JsonKey(name: 'sl_price') String? slPrice,
    @JsonKey(name: 'tp_size') String? tpSize,
    @JsonKey(name: 'sl_size') String? slSize,
    @JsonKey(name: 'fee_config') FeeConfig? feeConfig,
    @JsonKey(name: 'unpnl') String? unpnl,
    @JsonKey(name: 'realize_pnl') String? realizePnl,
    @JsonKey(name: 'status') int? status,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'pos_mode') int? positionMode,
    @JsonKey(name: 'acc_ff') String? accFundingFee,
  }) = _PositionItem;

  factory PositionItem.fromJson(Map<String, Object?> json) => _$PositionItemFromJson(json);

  bool get isClosed => status == 3;

  bool get isHolding => status == 1;
}

@freezed
abstract class FeeConfig with _$FeeConfig {
  const factory FeeConfig({
    @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
    @JsonKey(name: 'rate_multi') String? rateMulti,
    @JsonKey(name: 'rate_exp') String? rateExp,
    @JsonKey(name: 'pos_multi') String? posMulti,
    @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
    @JsonKey(name: 'max_order_size') String? maxOrderSize,
    @JsonKey(name: 'max_slippage') String? maxSlippage,
    @JsonKey(name: 'buffer_rate') String? bufferRate,
    @JsonKey(name: 'price_factor') String? priceFactor,
    @JsonKey(name: 'hair_cut') String? hairCut,
  }) = _FeeConfig;

  factory FeeConfig.fromJson(Map<String, Object?> json) => _$FeeConfigFromJson(json);
}
