import 'package:freezed_annotation/freezed_annotation.dart';
part 'public_app_info.freezed.dart';
part 'public_app_info.g.dart';

@freezed
abstract class PublicAppInfo with _$PublicAppInfo {
  const factory PublicAppInfo({
    @JsonKey(name: 'platform') int? platform,
    @JsonKey(name: 'version_code') int? versionCode,
    @JsonKey(name: 'version_name') String? versionName,
    @JsonKey(name: 'version_description') String? versionDescription,
    @JsonKey(name: 'is_force') int? isForce,
    @JsonKey(name: 'download_apk_file_url') String? downloadApkFileUrl,
    @JsonKey(name: 'apk_file_md5') String? apkFileMd5,
    @JsonKey(name: 'ios_app_store_url') String? iosAppStoreUrl,
  }) = _PublicAppInfo;

  factory PublicAppInfo.fromJson(Map<String, Object?> json) =>
      _$PublicAppInfoFromJson(json);
}