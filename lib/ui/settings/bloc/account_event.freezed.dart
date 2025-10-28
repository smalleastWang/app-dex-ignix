// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountEvent()';
  }
}

/// @nodoc
class $AccountEventCopyWith<$Res> {
  $AccountEventCopyWith(AccountEvent _, $Res Function(AccountEvent) __);
}

/// @nodoc

class Initialize implements AccountEvent {
  const Initialize();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initialize);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountEvent.initial()';
  }
}

/// @nodoc

class RefreshUserAssets implements AccountEvent {
  const RefreshUserAssets();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is RefreshUserAssets);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountEvent.refreshUserAssets()';
  }
}

/// @nodoc

class UserAssetsUpdated implements AccountEvent {
  const UserAssetsUpdated(this.userAssets);

  final UserAssets userAssets;

  /// Create a copy of AccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserAssetsUpdatedCopyWith<UserAssetsUpdated> get copyWith =>
      _$UserAssetsUpdatedCopyWithImpl<UserAssetsUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserAssetsUpdated &&
            (identical(other.userAssets, userAssets) ||
                other.userAssets == userAssets));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userAssets);

  @override
  String toString() {
    return 'AccountEvent.userAssetsUpdated(userAssets: $userAssets)';
  }
}

/// @nodoc
abstract mixin class $UserAssetsUpdatedCopyWith<$Res>
    implements $AccountEventCopyWith<$Res> {
  factory $UserAssetsUpdatedCopyWith(
          UserAssetsUpdated value, $Res Function(UserAssetsUpdated) _then) =
      _$UserAssetsUpdatedCopyWithImpl;
  @useResult
  $Res call({UserAssets userAssets});

  $UserAssetsCopyWith<$Res> get userAssets;
}

/// @nodoc
class _$UserAssetsUpdatedCopyWithImpl<$Res>
    implements $UserAssetsUpdatedCopyWith<$Res> {
  _$UserAssetsUpdatedCopyWithImpl(this._self, this._then);

  final UserAssetsUpdated _self;
  final $Res Function(UserAssetsUpdated) _then;

  /// Create a copy of AccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userAssets = null,
  }) {
    return _then(UserAssetsUpdated(
      null == userAssets
          ? _self.userAssets
          : userAssets // ignore: cast_nullable_to_non_nullable
              as UserAssets,
    ));
  }

  /// Create a copy of AccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserAssetsCopyWith<$Res> get userAssets {
    return $UserAssetsCopyWith<$Res>(_self.userAssets, (value) {
      return _then(_self.copyWith(userAssets: value));
    });
  }
}

/// @nodoc

class GetIsLogin implements AccountEvent {
  const GetIsLogin();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetIsLogin);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountEvent.getIsLogin()';
  }
}

/// @nodoc

class GetAccountInfo implements AccountEvent {
  const GetAccountInfo();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetAccountInfo);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountEvent.getAccountInfo()';
  }
}

/// @nodoc

class RefreshAccountInfo implements AccountEvent {
  const RefreshAccountInfo();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is RefreshAccountInfo);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountEvent.refreshAccountInfo()';
  }
}

/// @nodoc

class UploadFutureFlag implements AccountEvent {
  const UploadFutureFlag(this.flag);

  final bool flag;

  /// Create a copy of AccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadFutureFlagCopyWith<UploadFutureFlag> get copyWith =>
      _$UploadFutureFlagCopyWithImpl<UploadFutureFlag>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadFutureFlag &&
            (identical(other.flag, flag) || other.flag == flag));
  }

  @override
  int get hashCode => Object.hash(runtimeType, flag);

  @override
  String toString() {
    return 'AccountEvent.uploadFutureFlag(flag: $flag)';
  }
}

/// @nodoc
abstract mixin class $UploadFutureFlagCopyWith<$Res>
    implements $AccountEventCopyWith<$Res> {
  factory $UploadFutureFlagCopyWith(
          UploadFutureFlag value, $Res Function(UploadFutureFlag) _then) =
      _$UploadFutureFlagCopyWithImpl;
  @useResult
  $Res call({bool flag});
}

/// @nodoc
class _$UploadFutureFlagCopyWithImpl<$Res>
    implements $UploadFutureFlagCopyWith<$Res> {
  _$UploadFutureFlagCopyWithImpl(this._self, this._then);

  final UploadFutureFlag _self;
  final $Res Function(UploadFutureFlag) _then;

  /// Create a copy of AccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? flag = null,
  }) {
    return _then(UploadFutureFlag(
      null == flag
          ? _self.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
