import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_asset_form_web_socket.freezed.dart';
part 'user_asset_form_web_socket.g.dart';

@freezed
abstract class UserAssetFormWebSocket with _$UserAssetFormWebSocket {
  const factory UserAssetFormWebSocket({
    @JsonKey(name: 'available_balance') String? availableBalance,
    @JsonKey(name: 'freeze_balance') String? freezeBalance,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'change_type') int? changeType,
    @JsonKey(name: 'benefit_amount') String? benefitAmount,
    @JsonKey(name: 'change_ts') int? changeTs,
    @JsonKey(name: 'source_id') int? sourceId,
  }) = _UserAssetFormWebSocket;

  factory UserAssetFormWebSocket.fromJson(Map<String, Object?> json) => _$UserAssetFormWebSocketFromJson(json);
}
