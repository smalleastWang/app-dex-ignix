import 'package:ignix/core/constants.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'decimal_config_item.freezed.dart';
part 'decimal_config_item.g.dart';

@freezed
abstract class DecimalConfigItem with _$DecimalConfigItem {
  const factory DecimalConfigItem({
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'balance_decimal') @Default(DecimalConfigConstants.defaultBalanceDecimal) int balanceDecimal,
    @JsonKey(name: 'price_decimal') @Default(DecimalConfigConstants.defaultPriceDecimal) int priceDecimal,
    @JsonKey(name: 'coin_name') String? coinName,
  }) = _DecimalConfigItem;

  factory DecimalConfigItem.defaultConfig() => DecimalConfigItem(
        coinCode: null,
        balanceDecimal: DecimalConfigConstants.defaultBalanceDecimal,
        priceDecimal: DecimalConfigConstants.defaultPriceDecimal,
        coinName: null,
      );

  factory DecimalConfigItem.fromJson(Map<String, Object?> json) => _$DecimalConfigItemFromJson(json);
}
