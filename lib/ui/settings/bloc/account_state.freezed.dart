// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountState {
  bool get isLogin;
  AccountInfo get accountInfo;
  UserAssets get userAssets;
  String get totalBalance;
  bool get futureFlag;
  bool get hasLoadingUserAssets;

  /// Create a copy of AccountState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountStateCopyWith<AccountState> get copyWith =>
      _$AccountStateCopyWithImpl<AccountState>(
          this as AccountState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountState &&
            (identical(other.isLogin, isLogin) || other.isLogin == isLogin) &&
            (identical(other.accountInfo, accountInfo) ||
                other.accountInfo == accountInfo) &&
            (identical(other.userAssets, userAssets) ||
                other.userAssets == userAssets) &&
            (identical(other.totalBalance, totalBalance) ||
                other.totalBalance == totalBalance) &&
            (identical(other.futureFlag, futureFlag) ||
                other.futureFlag == futureFlag) &&
            (identical(other.hasLoadingUserAssets, hasLoadingUserAssets) ||
                other.hasLoadingUserAssets == hasLoadingUserAssets));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLogin, accountInfo, userAssets,
      totalBalance, futureFlag, hasLoadingUserAssets);

  @override
  String toString() {
    return 'AccountState(isLogin: $isLogin, accountInfo: $accountInfo, userAssets: $userAssets, totalBalance: $totalBalance, futureFlag: $futureFlag, hasLoadingUserAssets: $hasLoadingUserAssets)';
  }
}

/// @nodoc
abstract mixin class $AccountStateCopyWith<$Res> {
  factory $AccountStateCopyWith(
          AccountState value, $Res Function(AccountState) _then) =
      _$AccountStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLogin,
      AccountInfo accountInfo,
      UserAssets userAssets,
      String totalBalance,
      bool futureFlag,
      bool hasLoadingUserAssets});

  $AccountInfoCopyWith<$Res> get accountInfo;
  $UserAssetsCopyWith<$Res> get userAssets;
}

/// @nodoc
class _$AccountStateCopyWithImpl<$Res> implements $AccountStateCopyWith<$Res> {
  _$AccountStateCopyWithImpl(this._self, this._then);

  final AccountState _self;
  final $Res Function(AccountState) _then;

  /// Create a copy of AccountState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLogin = null,
    Object? accountInfo = null,
    Object? userAssets = null,
    Object? totalBalance = null,
    Object? futureFlag = null,
    Object? hasLoadingUserAssets = null,
  }) {
    return _then(_self.copyWith(
      isLogin: null == isLogin
          ? _self.isLogin
          : isLogin // ignore: cast_nullable_to_non_nullable
              as bool,
      accountInfo: null == accountInfo
          ? _self.accountInfo
          : accountInfo // ignore: cast_nullable_to_non_nullable
              as AccountInfo,
      userAssets: null == userAssets
          ? _self.userAssets
          : userAssets // ignore: cast_nullable_to_non_nullable
              as UserAssets,
      totalBalance: null == totalBalance
          ? _self.totalBalance
          : totalBalance // ignore: cast_nullable_to_non_nullable
              as String,
      futureFlag: null == futureFlag
          ? _self.futureFlag
          : futureFlag // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingUserAssets: null == hasLoadingUserAssets
          ? _self.hasLoadingUserAssets
          : hasLoadingUserAssets // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of AccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountInfoCopyWith<$Res> get accountInfo {
    return $AccountInfoCopyWith<$Res>(_self.accountInfo, (value) {
      return _then(_self.copyWith(accountInfo: value));
    });
  }

  /// Create a copy of AccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserAssetsCopyWith<$Res> get userAssets {
    return $UserAssetsCopyWith<$Res>(_self.userAssets, (value) {
      return _then(_self.copyWith(userAssets: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AccountState].
extension AccountStatePatterns on AccountState {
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
    TResult Function(_AccountState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccountState() when $default != null:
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
    TResult Function(_AccountState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountState():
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
    TResult? Function(_AccountState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountState() when $default != null:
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
            bool isLogin,
            AccountInfo accountInfo,
            UserAssets userAssets,
            String totalBalance,
            bool futureFlag,
            bool hasLoadingUserAssets)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccountState() when $default != null:
        return $default(_that.isLogin, _that.accountInfo, _that.userAssets,
            _that.totalBalance, _that.futureFlag, _that.hasLoadingUserAssets);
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
            bool isLogin,
            AccountInfo accountInfo,
            UserAssets userAssets,
            String totalBalance,
            bool futureFlag,
            bool hasLoadingUserAssets)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountState():
        return $default(_that.isLogin, _that.accountInfo, _that.userAssets,
            _that.totalBalance, _that.futureFlag, _that.hasLoadingUserAssets);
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
            bool isLogin,
            AccountInfo accountInfo,
            UserAssets userAssets,
            String totalBalance,
            bool futureFlag,
            bool hasLoadingUserAssets)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountState() when $default != null:
        return $default(_that.isLogin, _that.accountInfo, _that.userAssets,
            _that.totalBalance, _that.futureFlag, _that.hasLoadingUserAssets);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AccountState implements AccountState {
  const _AccountState(
      {this.isLogin = false,
      this.accountInfo = const AccountInfo(),
      this.userAssets = const UserAssets(),
      this.totalBalance = "0",
      this.futureFlag = true,
      this.hasLoadingUserAssets = true});

  @override
  @JsonKey()
  final bool isLogin;
  @override
  @JsonKey()
  final AccountInfo accountInfo;
  @override
  @JsonKey()
  final UserAssets userAssets;
  @override
  @JsonKey()
  final String totalBalance;
  @override
  @JsonKey()
  final bool futureFlag;
  @override
  @JsonKey()
  final bool hasLoadingUserAssets;

  /// Create a copy of AccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AccountStateCopyWith<_AccountState> get copyWith =>
      __$AccountStateCopyWithImpl<_AccountState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AccountState &&
            (identical(other.isLogin, isLogin) || other.isLogin == isLogin) &&
            (identical(other.accountInfo, accountInfo) ||
                other.accountInfo == accountInfo) &&
            (identical(other.userAssets, userAssets) ||
                other.userAssets == userAssets) &&
            (identical(other.totalBalance, totalBalance) ||
                other.totalBalance == totalBalance) &&
            (identical(other.futureFlag, futureFlag) ||
                other.futureFlag == futureFlag) &&
            (identical(other.hasLoadingUserAssets, hasLoadingUserAssets) ||
                other.hasLoadingUserAssets == hasLoadingUserAssets));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLogin, accountInfo, userAssets,
      totalBalance, futureFlag, hasLoadingUserAssets);

  @override
  String toString() {
    return 'AccountState(isLogin: $isLogin, accountInfo: $accountInfo, userAssets: $userAssets, totalBalance: $totalBalance, futureFlag: $futureFlag, hasLoadingUserAssets: $hasLoadingUserAssets)';
  }
}

/// @nodoc
abstract mixin class _$AccountStateCopyWith<$Res>
    implements $AccountStateCopyWith<$Res> {
  factory _$AccountStateCopyWith(
          _AccountState value, $Res Function(_AccountState) _then) =
      __$AccountStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLogin,
      AccountInfo accountInfo,
      UserAssets userAssets,
      String totalBalance,
      bool futureFlag,
      bool hasLoadingUserAssets});

  @override
  $AccountInfoCopyWith<$Res> get accountInfo;
  @override
  $UserAssetsCopyWith<$Res> get userAssets;
}

/// @nodoc
class __$AccountStateCopyWithImpl<$Res>
    implements _$AccountStateCopyWith<$Res> {
  __$AccountStateCopyWithImpl(this._self, this._then);

  final _AccountState _self;
  final $Res Function(_AccountState) _then;

  /// Create a copy of AccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLogin = null,
    Object? accountInfo = null,
    Object? userAssets = null,
    Object? totalBalance = null,
    Object? futureFlag = null,
    Object? hasLoadingUserAssets = null,
  }) {
    return _then(_AccountState(
      isLogin: null == isLogin
          ? _self.isLogin
          : isLogin // ignore: cast_nullable_to_non_nullable
              as bool,
      accountInfo: null == accountInfo
          ? _self.accountInfo
          : accountInfo // ignore: cast_nullable_to_non_nullable
              as AccountInfo,
      userAssets: null == userAssets
          ? _self.userAssets
          : userAssets // ignore: cast_nullable_to_non_nullable
              as UserAssets,
      totalBalance: null == totalBalance
          ? _self.totalBalance
          : totalBalance // ignore: cast_nullable_to_non_nullable
              as String,
      futureFlag: null == futureFlag
          ? _self.futureFlag
          : futureFlag // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingUserAssets: null == hasLoadingUserAssets
          ? _self.hasLoadingUserAssets
          : hasLoadingUserAssets // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of AccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountInfoCopyWith<$Res> get accountInfo {
    return $AccountInfoCopyWith<$Res>(_self.accountInfo, (value) {
      return _then(_self.copyWith(accountInfo: value));
    });
  }

  /// Create a copy of AccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserAssetsCopyWith<$Res> get userAssets {
    return $UserAssetsCopyWith<$Res>(_self.userAssets, (value) {
      return _then(_self.copyWith(userAssets: value));
    });
  }
}

// dart format on
