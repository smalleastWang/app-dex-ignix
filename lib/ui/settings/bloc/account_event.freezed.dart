// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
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

/// Adds pattern-matching-related methods to [AccountEvent].
extension AccountEventPatterns on AccountEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initialize value)? initial,
    TResult Function(RefreshUserAssets value)? refreshUserAssets,
    TResult Function(UserAssetsUpdated value)? userAssetsUpdated,
    TResult Function(GetIsLogin value)? getIsLogin,
    TResult Function(GetAccountInfo value)? getAccountInfo,
    TResult Function(RefreshAccountInfo value)? refreshAccountInfo,
    TResult Function(UploadFutureFlag value)? uploadFutureFlag,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initial != null:
        return initial(_that);
      case RefreshUserAssets() when refreshUserAssets != null:
        return refreshUserAssets(_that);
      case UserAssetsUpdated() when userAssetsUpdated != null:
        return userAssetsUpdated(_that);
      case GetIsLogin() when getIsLogin != null:
        return getIsLogin(_that);
      case GetAccountInfo() when getAccountInfo != null:
        return getAccountInfo(_that);
      case RefreshAccountInfo() when refreshAccountInfo != null:
        return refreshAccountInfo(_that);
      case UploadFutureFlag() when uploadFutureFlag != null:
        return uploadFutureFlag(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(Initialize value) initial,
    required TResult Function(RefreshUserAssets value) refreshUserAssets,
    required TResult Function(UserAssetsUpdated value) userAssetsUpdated,
    required TResult Function(GetIsLogin value) getIsLogin,
    required TResult Function(GetAccountInfo value) getAccountInfo,
    required TResult Function(RefreshAccountInfo value) refreshAccountInfo,
    required TResult Function(UploadFutureFlag value) uploadFutureFlag,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initial(_that);
      case RefreshUserAssets():
        return refreshUserAssets(_that);
      case UserAssetsUpdated():
        return userAssetsUpdated(_that);
      case GetIsLogin():
        return getIsLogin(_that);
      case GetAccountInfo():
        return getAccountInfo(_that);
      case RefreshAccountInfo():
        return refreshAccountInfo(_that);
      case UploadFutureFlag():
        return uploadFutureFlag(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initialize value)? initial,
    TResult? Function(RefreshUserAssets value)? refreshUserAssets,
    TResult? Function(UserAssetsUpdated value)? userAssetsUpdated,
    TResult? Function(GetIsLogin value)? getIsLogin,
    TResult? Function(GetAccountInfo value)? getAccountInfo,
    TResult? Function(RefreshAccountInfo value)? refreshAccountInfo,
    TResult? Function(UploadFutureFlag value)? uploadFutureFlag,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initial != null:
        return initial(_that);
      case RefreshUserAssets() when refreshUserAssets != null:
        return refreshUserAssets(_that);
      case UserAssetsUpdated() when userAssetsUpdated != null:
        return userAssetsUpdated(_that);
      case GetIsLogin() when getIsLogin != null:
        return getIsLogin(_that);
      case GetAccountInfo() when getAccountInfo != null:
        return getAccountInfo(_that);
      case RefreshAccountInfo() when refreshAccountInfo != null:
        return refreshAccountInfo(_that);
      case UploadFutureFlag() when uploadFutureFlag != null:
        return uploadFutureFlag(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? refreshUserAssets,
    TResult Function(UserAssets userAssets)? userAssetsUpdated,
    TResult Function()? getIsLogin,
    TResult Function()? getAccountInfo,
    TResult Function()? refreshAccountInfo,
    TResult Function(bool flag)? uploadFutureFlag,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initial != null:
        return initial();
      case RefreshUserAssets() when refreshUserAssets != null:
        return refreshUserAssets();
      case UserAssetsUpdated() when userAssetsUpdated != null:
        return userAssetsUpdated(_that.userAssets);
      case GetIsLogin() when getIsLogin != null:
        return getIsLogin();
      case GetAccountInfo() when getAccountInfo != null:
        return getAccountInfo();
      case RefreshAccountInfo() when refreshAccountInfo != null:
        return refreshAccountInfo();
      case UploadFutureFlag() when uploadFutureFlag != null:
        return uploadFutureFlag(_that.flag);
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
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() refreshUserAssets,
    required TResult Function(UserAssets userAssets) userAssetsUpdated,
    required TResult Function() getIsLogin,
    required TResult Function() getAccountInfo,
    required TResult Function() refreshAccountInfo,
    required TResult Function(bool flag) uploadFutureFlag,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initial();
      case RefreshUserAssets():
        return refreshUserAssets();
      case UserAssetsUpdated():
        return userAssetsUpdated(_that.userAssets);
      case GetIsLogin():
        return getIsLogin();
      case GetAccountInfo():
        return getAccountInfo();
      case RefreshAccountInfo():
        return refreshAccountInfo();
      case UploadFutureFlag():
        return uploadFutureFlag(_that.flag);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? refreshUserAssets,
    TResult? Function(UserAssets userAssets)? userAssetsUpdated,
    TResult? Function()? getIsLogin,
    TResult? Function()? getAccountInfo,
    TResult? Function()? refreshAccountInfo,
    TResult? Function(bool flag)? uploadFutureFlag,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initial != null:
        return initial();
      case RefreshUserAssets() when refreshUserAssets != null:
        return refreshUserAssets();
      case UserAssetsUpdated() when userAssetsUpdated != null:
        return userAssetsUpdated(_that.userAssets);
      case GetIsLogin() when getIsLogin != null:
        return getIsLogin();
      case GetAccountInfo() when getAccountInfo != null:
        return getAccountInfo();
      case RefreshAccountInfo() when refreshAccountInfo != null:
        return refreshAccountInfo();
      case UploadFutureFlag() when uploadFutureFlag != null:
        return uploadFutureFlag(_that.flag);
      case _:
        return null;
    }
  }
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
