import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_for_login_resp.freezed.dart';
part 'apply_for_login_resp.g.dart';

@freezed
abstract class ApplyForLoginResp with _$ApplyForLoginResp {
  const factory ApplyForLoginResp({
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'str_account_id') String? accountId,
  }) = _ApplyForLoginResp;

  factory ApplyForLoginResp.fromJson(Map<String, Object?> json) => _$ApplyForLoginRespFromJson(json);
}
