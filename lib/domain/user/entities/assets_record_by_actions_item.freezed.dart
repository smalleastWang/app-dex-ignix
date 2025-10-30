// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assets_record_by_actions_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssetsRecordByActionsItem {
  @JsonKey(name: 'account_id')
  int? get accountId;
  @JsonKey(name: 'action')
  int? get action;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'amount')
  String? get amount;
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @JsonKey(name: 'status')
  int? get status;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'logo')
  String? get logo;
  @JsonKey(name: 'extra')
  String? get extra;

  /// Create a copy of AssetsRecordByActionsItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssetsRecordByActionsItemCopyWith<AssetsRecordByActionsItem> get copyWith =>
      _$AssetsRecordByActionsItemCopyWithImpl<AssetsRecordByActionsItem>(
          this as AssetsRecordByActionsItem, _$identity);

  /// Serializes this AssetsRecordByActionsItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssetsRecordByActionsItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.logo, logo) || other.logo == logo) &&
            (identical(other.extra, extra) || other.extra == extra));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, action, coinCode,
      amount, createdAt, status, coinName, logo, extra);

  @override
  String toString() {
    return 'AssetsRecordByActionsItem(accountId: $accountId, action: $action, coinCode: $coinCode, amount: $amount, createdAt: $createdAt, status: $status, coinName: $coinName, logo: $logo, extra: $extra)';
  }
}

/// @nodoc
abstract mixin class $AssetsRecordByActionsItemCopyWith<$Res> {
  factory $AssetsRecordByActionsItemCopyWith(AssetsRecordByActionsItem value,
          $Res Function(AssetsRecordByActionsItem) _then) =
      _$AssetsRecordByActionsItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') int? accountId,
      @JsonKey(name: 'action') int? action,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'amount') String? amount,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'logo') String? logo,
      @JsonKey(name: 'extra') String? extra});
}

/// @nodoc
class _$AssetsRecordByActionsItemCopyWithImpl<$Res>
    implements $AssetsRecordByActionsItemCopyWith<$Res> {
  _$AssetsRecordByActionsItemCopyWithImpl(this._self, this._then);

  final AssetsRecordByActionsItem _self;
  final $Res Function(AssetsRecordByActionsItem) _then;

  /// Create a copy of AssetsRecordByActionsItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? action = freezed,
    Object? coinCode = freezed,
    Object? amount = freezed,
    Object? createdAt = freezed,
    Object? status = freezed,
    Object? coinName = freezed,
    Object? logo = freezed,
    Object? extra = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as int?,
      action: freezed == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as int?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      logo: freezed == logo
          ? _self.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
      extra: freezed == extra
          ? _self.extra
          : extra // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AssetsRecordByActionsItem].
extension AssetsRecordByActionsItemPatterns on AssetsRecordByActionsItem {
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
    TResult Function(_AssetsRecordByActionsItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetsRecordByActionsItem() when $default != null:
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
    TResult Function(_AssetsRecordByActionsItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetsRecordByActionsItem():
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
    TResult? Function(_AssetsRecordByActionsItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetsRecordByActionsItem() when $default != null:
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
            @JsonKey(name: 'account_id') int? accountId,
            @JsonKey(name: 'action') int? action,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'amount') String? amount,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'logo') String? logo,
            @JsonKey(name: 'extra') String? extra)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetsRecordByActionsItem() when $default != null:
        return $default(
            _that.accountId,
            _that.action,
            _that.coinCode,
            _that.amount,
            _that.createdAt,
            _that.status,
            _that.coinName,
            _that.logo,
            _that.extra);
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
            @JsonKey(name: 'account_id') int? accountId,
            @JsonKey(name: 'action') int? action,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'amount') String? amount,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'logo') String? logo,
            @JsonKey(name: 'extra') String? extra)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetsRecordByActionsItem():
        return $default(
            _that.accountId,
            _that.action,
            _that.coinCode,
            _that.amount,
            _that.createdAt,
            _that.status,
            _that.coinName,
            _that.logo,
            _that.extra);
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
            @JsonKey(name: 'account_id') int? accountId,
            @JsonKey(name: 'action') int? action,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'amount') String? amount,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'logo') String? logo,
            @JsonKey(name: 'extra') String? extra)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetsRecordByActionsItem() when $default != null:
        return $default(
            _that.accountId,
            _that.action,
            _that.coinCode,
            _that.amount,
            _that.createdAt,
            _that.status,
            _that.coinName,
            _that.logo,
            _that.extra);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AssetsRecordByActionsItem implements AssetsRecordByActionsItem {
  const _AssetsRecordByActionsItem(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'action') this.action,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'amount') this.amount,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'logo') this.logo,
      @JsonKey(name: 'extra') this.extra});
  factory _AssetsRecordByActionsItem.fromJson(Map<String, dynamic> json) =>
      _$AssetsRecordByActionsItemFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final int? accountId;
  @override
  @JsonKey(name: 'action')
  final int? action;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'amount')
  final String? amount;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'status')
  final int? status;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'logo')
  final String? logo;
  @override
  @JsonKey(name: 'extra')
  final String? extra;

  /// Create a copy of AssetsRecordByActionsItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssetsRecordByActionsItemCopyWith<_AssetsRecordByActionsItem>
      get copyWith =>
          __$AssetsRecordByActionsItemCopyWithImpl<_AssetsRecordByActionsItem>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AssetsRecordByActionsItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssetsRecordByActionsItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.logo, logo) || other.logo == logo) &&
            (identical(other.extra, extra) || other.extra == extra));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, action, coinCode,
      amount, createdAt, status, coinName, logo, extra);

  @override
  String toString() {
    return 'AssetsRecordByActionsItem(accountId: $accountId, action: $action, coinCode: $coinCode, amount: $amount, createdAt: $createdAt, status: $status, coinName: $coinName, logo: $logo, extra: $extra)';
  }
}

/// @nodoc
abstract mixin class _$AssetsRecordByActionsItemCopyWith<$Res>
    implements $AssetsRecordByActionsItemCopyWith<$Res> {
  factory _$AssetsRecordByActionsItemCopyWith(_AssetsRecordByActionsItem value,
          $Res Function(_AssetsRecordByActionsItem) _then) =
      __$AssetsRecordByActionsItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') int? accountId,
      @JsonKey(name: 'action') int? action,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'amount') String? amount,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'logo') String? logo,
      @JsonKey(name: 'extra') String? extra});
}

/// @nodoc
class __$AssetsRecordByActionsItemCopyWithImpl<$Res>
    implements _$AssetsRecordByActionsItemCopyWith<$Res> {
  __$AssetsRecordByActionsItemCopyWithImpl(this._self, this._then);

  final _AssetsRecordByActionsItem _self;
  final $Res Function(_AssetsRecordByActionsItem) _then;

  /// Create a copy of AssetsRecordByActionsItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? action = freezed,
    Object? coinCode = freezed,
    Object? amount = freezed,
    Object? createdAt = freezed,
    Object? status = freezed,
    Object? coinName = freezed,
    Object? logo = freezed,
    Object? extra = freezed,
  }) {
    return _then(_AssetsRecordByActionsItem(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as int?,
      action: freezed == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as int?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      logo: freezed == logo
          ? _self.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
      extra: freezed == extra
          ? _self.extra
          : extra // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
