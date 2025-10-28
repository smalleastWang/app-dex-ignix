import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_assets.freezed.dart';
part 'user_assets.g.dart';

@freezed
abstract class UserAssets with _$UserAssets {
  const factory UserAssets({
    @JsonKey(name: 'list') List<UserAssetsItem>? list,
  }) = _UserAssets;

  factory UserAssets.fromJson(Map<String, Object?> json) => _$UserAssetsFromJson(json);
}

@freezed
abstract class UserAssetsItem with _$UserAssetsItem {
  const UserAssetsItem._();

  const factory UserAssetsItem({
    @JsonKey(name: 'coin_address') String? coinAddress,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'available_balance') String? availableBalance,
    @JsonKey(name: 'freeze_balance') String? freezeBalance,
    @JsonKey(name: 'max_withdraw_amount') String? maxWithdrawAmount,
    @JsonKey(name: 'simulation_balance') String? simulationBalance,
    @JsonKey(name: 'un_pnl') String? unPnl,
    @JsonKey(name: 'wd_frz') String? wdFrz,
    @JsonKey(name: 'cro_un_pnl') String? croUnPnl,
    @JsonKey(name: 'isol_un_pnl') String? isolUnPnl,
    @JsonKey(name: 'isol_frz') String? isolFrz,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'coin_sub_info') CoinSubInfo? coinSubInfo,
  }) = _UserAssetsItem;

  factory UserAssetsItem.fromJson(Map<String, Object?> json) => _$UserAssetsItemFromJson(json);
}

@freezed
abstract class CoinSubInfo with _$CoinSubInfo {
  const factory CoinSubInfo({
    @JsonKey(name: 'price') String? price,
    @JsonKey(name: 'logo') String? logo,
  }) = _CoinSubInfo;

  factory CoinSubInfo.fromJson(Map<String, Object?> json) => _$CoinSubInfoFromJson(json);
}
