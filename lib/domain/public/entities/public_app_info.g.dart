// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_app_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicAppInfo _$PublicAppInfoFromJson(Map<String, dynamic> json) =>
    _PublicAppInfo(
      platform: (json['platform'] as num?)?.toInt(),
      versionCode: (json['version_code'] as num?)?.toInt(),
      versionName: json['version_name'] as String?,
      versionDescription: json['version_description'] as String?,
      isForce: (json['is_force'] as num?)?.toInt(),
      downloadApkFileUrl: json['download_apk_file_url'] as String?,
      apkFileMd5: json['apk_file_md5'] as String?,
      iosAppStoreUrl: json['ios_app_store_url'] as String?,
    );

Map<String, dynamic> _$PublicAppInfoToJson(_PublicAppInfo instance) =>
    <String, dynamic>{
      'platform': instance.platform,
      'version_code': instance.versionCode,
      'version_name': instance.versionName,
      'version_description': instance.versionDescription,
      'is_force': instance.isForce,
      'download_apk_file_url': instance.downloadApkFileUrl,
      'apk_file_md5': instance.apkFileMd5,
      'ios_app_store_url': instance.iosAppStoreUrl,
    };
