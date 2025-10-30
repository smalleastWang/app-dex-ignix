// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_app_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicAppInfo {
  @JsonKey(name: 'platform')
  int? get platform;
  @JsonKey(name: 'version_code')
  int? get versionCode;
  @JsonKey(name: 'version_name')
  String? get versionName;
  @JsonKey(name: 'version_description')
  String? get versionDescription;
  @JsonKey(name: 'is_force')
  int? get isForce;
  @JsonKey(name: 'download_apk_file_url')
  String? get downloadApkFileUrl;
  @JsonKey(name: 'apk_file_md5')
  String? get apkFileMd5;
  @JsonKey(name: 'ios_app_store_url')
  String? get iosAppStoreUrl;

  /// Create a copy of PublicAppInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicAppInfoCopyWith<PublicAppInfo> get copyWith =>
      _$PublicAppInfoCopyWithImpl<PublicAppInfo>(
          this as PublicAppInfo, _$identity);

  /// Serializes this PublicAppInfo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicAppInfo &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.versionCode, versionCode) ||
                other.versionCode == versionCode) &&
            (identical(other.versionName, versionName) ||
                other.versionName == versionName) &&
            (identical(other.versionDescription, versionDescription) ||
                other.versionDescription == versionDescription) &&
            (identical(other.isForce, isForce) || other.isForce == isForce) &&
            (identical(other.downloadApkFileUrl, downloadApkFileUrl) ||
                other.downloadApkFileUrl == downloadApkFileUrl) &&
            (identical(other.apkFileMd5, apkFileMd5) ||
                other.apkFileMd5 == apkFileMd5) &&
            (identical(other.iosAppStoreUrl, iosAppStoreUrl) ||
                other.iosAppStoreUrl == iosAppStoreUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      platform,
      versionCode,
      versionName,
      versionDescription,
      isForce,
      downloadApkFileUrl,
      apkFileMd5,
      iosAppStoreUrl);

  @override
  String toString() {
    return 'PublicAppInfo(platform: $platform, versionCode: $versionCode, versionName: $versionName, versionDescription: $versionDescription, isForce: $isForce, downloadApkFileUrl: $downloadApkFileUrl, apkFileMd5: $apkFileMd5, iosAppStoreUrl: $iosAppStoreUrl)';
  }
}

/// @nodoc
abstract mixin class $PublicAppInfoCopyWith<$Res> {
  factory $PublicAppInfoCopyWith(
          PublicAppInfo value, $Res Function(PublicAppInfo) _then) =
      _$PublicAppInfoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'platform') int? platform,
      @JsonKey(name: 'version_code') int? versionCode,
      @JsonKey(name: 'version_name') String? versionName,
      @JsonKey(name: 'version_description') String? versionDescription,
      @JsonKey(name: 'is_force') int? isForce,
      @JsonKey(name: 'download_apk_file_url') String? downloadApkFileUrl,
      @JsonKey(name: 'apk_file_md5') String? apkFileMd5,
      @JsonKey(name: 'ios_app_store_url') String? iosAppStoreUrl});
}

/// @nodoc
class _$PublicAppInfoCopyWithImpl<$Res>
    implements $PublicAppInfoCopyWith<$Res> {
  _$PublicAppInfoCopyWithImpl(this._self, this._then);

  final PublicAppInfo _self;
  final $Res Function(PublicAppInfo) _then;

  /// Create a copy of PublicAppInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? platform = freezed,
    Object? versionCode = freezed,
    Object? versionName = freezed,
    Object? versionDescription = freezed,
    Object? isForce = freezed,
    Object? downloadApkFileUrl = freezed,
    Object? apkFileMd5 = freezed,
    Object? iosAppStoreUrl = freezed,
  }) {
    return _then(_self.copyWith(
      platform: freezed == platform
          ? _self.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as int?,
      versionCode: freezed == versionCode
          ? _self.versionCode
          : versionCode // ignore: cast_nullable_to_non_nullable
              as int?,
      versionName: freezed == versionName
          ? _self.versionName
          : versionName // ignore: cast_nullable_to_non_nullable
              as String?,
      versionDescription: freezed == versionDescription
          ? _self.versionDescription
          : versionDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      isForce: freezed == isForce
          ? _self.isForce
          : isForce // ignore: cast_nullable_to_non_nullable
              as int?,
      downloadApkFileUrl: freezed == downloadApkFileUrl
          ? _self.downloadApkFileUrl
          : downloadApkFileUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      apkFileMd5: freezed == apkFileMd5
          ? _self.apkFileMd5
          : apkFileMd5 // ignore: cast_nullable_to_non_nullable
              as String?,
      iosAppStoreUrl: freezed == iosAppStoreUrl
          ? _self.iosAppStoreUrl
          : iosAppStoreUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PublicAppInfo].
extension PublicAppInfoPatterns on PublicAppInfo {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_PublicAppInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicAppInfo() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_PublicAppInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicAppInfo():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_PublicAppInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicAppInfo() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'platform') int? platform,
            @JsonKey(name: 'version_code') int? versionCode,
            @JsonKey(name: 'version_name') String? versionName,
            @JsonKey(name: 'version_description') String? versionDescription,
            @JsonKey(name: 'is_force') int? isForce,
            @JsonKey(name: 'download_apk_file_url') String? downloadApkFileUrl,
            @JsonKey(name: 'apk_file_md5') String? apkFileMd5,
            @JsonKey(name: 'ios_app_store_url') String? iosAppStoreUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicAppInfo() when $default != null:
        return $default(
            _that.platform,
            _that.versionCode,
            _that.versionName,
            _that.versionDescription,
            _that.isForce,
            _that.downloadApkFileUrl,
            _that.apkFileMd5,
            _that.iosAppStoreUrl);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'platform') int? platform,
            @JsonKey(name: 'version_code') int? versionCode,
            @JsonKey(name: 'version_name') String? versionName,
            @JsonKey(name: 'version_description') String? versionDescription,
            @JsonKey(name: 'is_force') int? isForce,
            @JsonKey(name: 'download_apk_file_url') String? downloadApkFileUrl,
            @JsonKey(name: 'apk_file_md5') String? apkFileMd5,
            @JsonKey(name: 'ios_app_store_url') String? iosAppStoreUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicAppInfo():
        return $default(
            _that.platform,
            _that.versionCode,
            _that.versionName,
            _that.versionDescription,
            _that.isForce,
            _that.downloadApkFileUrl,
            _that.apkFileMd5,
            _that.iosAppStoreUrl);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: 'platform') int? platform,
            @JsonKey(name: 'version_code') int? versionCode,
            @JsonKey(name: 'version_name') String? versionName,
            @JsonKey(name: 'version_description') String? versionDescription,
            @JsonKey(name: 'is_force') int? isForce,
            @JsonKey(name: 'download_apk_file_url') String? downloadApkFileUrl,
            @JsonKey(name: 'apk_file_md5') String? apkFileMd5,
            @JsonKey(name: 'ios_app_store_url') String? iosAppStoreUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicAppInfo() when $default != null:
        return $default(
            _that.platform,
            _that.versionCode,
            _that.versionName,
            _that.versionDescription,
            _that.isForce,
            _that.downloadApkFileUrl,
            _that.apkFileMd5,
            _that.iosAppStoreUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PublicAppInfo implements PublicAppInfo {
  const _PublicAppInfo(
      {@JsonKey(name: 'platform') this.platform,
      @JsonKey(name: 'version_code') this.versionCode,
      @JsonKey(name: 'version_name') this.versionName,
      @JsonKey(name: 'version_description') this.versionDescription,
      @JsonKey(name: 'is_force') this.isForce,
      @JsonKey(name: 'download_apk_file_url') this.downloadApkFileUrl,
      @JsonKey(name: 'apk_file_md5') this.apkFileMd5,
      @JsonKey(name: 'ios_app_store_url') this.iosAppStoreUrl});
  factory _PublicAppInfo.fromJson(Map<String, dynamic> json) =>
      _$PublicAppInfoFromJson(json);

  @override
  @JsonKey(name: 'platform')
  final int? platform;
  @override
  @JsonKey(name: 'version_code')
  final int? versionCode;
  @override
  @JsonKey(name: 'version_name')
  final String? versionName;
  @override
  @JsonKey(name: 'version_description')
  final String? versionDescription;
  @override
  @JsonKey(name: 'is_force')
  final int? isForce;
  @override
  @JsonKey(name: 'download_apk_file_url')
  final String? downloadApkFileUrl;
  @override
  @JsonKey(name: 'apk_file_md5')
  final String? apkFileMd5;
  @override
  @JsonKey(name: 'ios_app_store_url')
  final String? iosAppStoreUrl;

  /// Create a copy of PublicAppInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicAppInfoCopyWith<_PublicAppInfo> get copyWith =>
      __$PublicAppInfoCopyWithImpl<_PublicAppInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PublicAppInfoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicAppInfo &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.versionCode, versionCode) ||
                other.versionCode == versionCode) &&
            (identical(other.versionName, versionName) ||
                other.versionName == versionName) &&
            (identical(other.versionDescription, versionDescription) ||
                other.versionDescription == versionDescription) &&
            (identical(other.isForce, isForce) || other.isForce == isForce) &&
            (identical(other.downloadApkFileUrl, downloadApkFileUrl) ||
                other.downloadApkFileUrl == downloadApkFileUrl) &&
            (identical(other.apkFileMd5, apkFileMd5) ||
                other.apkFileMd5 == apkFileMd5) &&
            (identical(other.iosAppStoreUrl, iosAppStoreUrl) ||
                other.iosAppStoreUrl == iosAppStoreUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      platform,
      versionCode,
      versionName,
      versionDescription,
      isForce,
      downloadApkFileUrl,
      apkFileMd5,
      iosAppStoreUrl);

  @override
  String toString() {
    return 'PublicAppInfo(platform: $platform, versionCode: $versionCode, versionName: $versionName, versionDescription: $versionDescription, isForce: $isForce, downloadApkFileUrl: $downloadApkFileUrl, apkFileMd5: $apkFileMd5, iosAppStoreUrl: $iosAppStoreUrl)';
  }
}

/// @nodoc
abstract mixin class _$PublicAppInfoCopyWith<$Res>
    implements $PublicAppInfoCopyWith<$Res> {
  factory _$PublicAppInfoCopyWith(
          _PublicAppInfo value, $Res Function(_PublicAppInfo) _then) =
      __$PublicAppInfoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'platform') int? platform,
      @JsonKey(name: 'version_code') int? versionCode,
      @JsonKey(name: 'version_name') String? versionName,
      @JsonKey(name: 'version_description') String? versionDescription,
      @JsonKey(name: 'is_force') int? isForce,
      @JsonKey(name: 'download_apk_file_url') String? downloadApkFileUrl,
      @JsonKey(name: 'apk_file_md5') String? apkFileMd5,
      @JsonKey(name: 'ios_app_store_url') String? iosAppStoreUrl});
}

/// @nodoc
class __$PublicAppInfoCopyWithImpl<$Res>
    implements _$PublicAppInfoCopyWith<$Res> {
  __$PublicAppInfoCopyWithImpl(this._self, this._then);

  final _PublicAppInfo _self;
  final $Res Function(_PublicAppInfo) _then;

  /// Create a copy of PublicAppInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? platform = freezed,
    Object? versionCode = freezed,
    Object? versionName = freezed,
    Object? versionDescription = freezed,
    Object? isForce = freezed,
    Object? downloadApkFileUrl = freezed,
    Object? apkFileMd5 = freezed,
    Object? iosAppStoreUrl = freezed,
  }) {
    return _then(_PublicAppInfo(
      platform: freezed == platform
          ? _self.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as int?,
      versionCode: freezed == versionCode
          ? _self.versionCode
          : versionCode // ignore: cast_nullable_to_non_nullable
              as int?,
      versionName: freezed == versionName
          ? _self.versionName
          : versionName // ignore: cast_nullable_to_non_nullable
              as String?,
      versionDescription: freezed == versionDescription
          ? _self.versionDescription
          : versionDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      isForce: freezed == isForce
          ? _self.isForce
          : isForce // ignore: cast_nullable_to_non_nullable
              as int?,
      downloadApkFileUrl: freezed == downloadApkFileUrl
          ? _self.downloadApkFileUrl
          : downloadApkFileUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      apkFileMd5: freezed == apkFileMd5
          ? _self.apkFileMd5
          : apkFileMd5 // ignore: cast_nullable_to_non_nullable
              as String?,
      iosAppStoreUrl: freezed == iosAppStoreUrl
          ? _self.iosAppStoreUrl
          : iosAppStoreUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
