// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invitee_list_item_v3.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InviteeListItemV3 {
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'nickname')
  String? get nickname;
  @JsonKey(name: 'createdAt')
  String? get createdAt;
  @JsonKey(name: 'total_fee')
  String? get totalFee;
  @JsonKey(name: 'total_profit')
  String? get totalProfit;
  @JsonKey(name: 'total_rebate')
  int? get totalRebate;

  /// Create a copy of InviteeListItemV3
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InviteeListItemV3CopyWith<InviteeListItemV3> get copyWith =>
      _$InviteeListItemV3CopyWithImpl<InviteeListItemV3>(
          this as InviteeListItemV3, _$identity);

  /// Serializes this InviteeListItemV3 to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InviteeListItemV3 &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.totalFee, totalFee) ||
                other.totalFee == totalFee) &&
            (identical(other.totalProfit, totalProfit) ||
                other.totalProfit == totalProfit) &&
            (identical(other.totalRebate, totalRebate) ||
                other.totalRebate == totalRebate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, nickname, createdAt,
      totalFee, totalProfit, totalRebate);

  @override
  String toString() {
    return 'InviteeListItemV3(accountId: $accountId, nickname: $nickname, createdAt: $createdAt, totalFee: $totalFee, totalProfit: $totalProfit, totalRebate: $totalRebate)';
  }
}

/// @nodoc
abstract mixin class $InviteeListItemV3CopyWith<$Res> {
  factory $InviteeListItemV3CopyWith(
          InviteeListItemV3 value, $Res Function(InviteeListItemV3) _then) =
      _$InviteeListItemV3CopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'nickname') String? nickname,
      @JsonKey(name: 'createdAt') String? createdAt,
      @JsonKey(name: 'total_fee') String? totalFee,
      @JsonKey(name: 'total_profit') String? totalProfit,
      @JsonKey(name: 'total_rebate') int? totalRebate});
}

/// @nodoc
class _$InviteeListItemV3CopyWithImpl<$Res>
    implements $InviteeListItemV3CopyWith<$Res> {
  _$InviteeListItemV3CopyWithImpl(this._self, this._then);

  final InviteeListItemV3 _self;
  final $Res Function(InviteeListItemV3) _then;

  /// Create a copy of InviteeListItemV3
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? nickname = freezed,
    Object? createdAt = freezed,
    Object? totalFee = freezed,
    Object? totalProfit = freezed,
    Object? totalRebate = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      totalFee: freezed == totalFee
          ? _self.totalFee
          : totalFee // ignore: cast_nullable_to_non_nullable
              as String?,
      totalProfit: freezed == totalProfit
          ? _self.totalProfit
          : totalProfit // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebate: freezed == totalRebate
          ? _self.totalRebate
          : totalRebate // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [InviteeListItemV3].
extension InviteeListItemV3Patterns on InviteeListItemV3 {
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
    TResult Function(_InviteeListItemV3 value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InviteeListItemV3() when $default != null:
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
    TResult Function(_InviteeListItemV3 value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InviteeListItemV3():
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
    TResult? Function(_InviteeListItemV3 value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InviteeListItemV3() when $default != null:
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'createdAt') String? createdAt,
            @JsonKey(name: 'total_fee') String? totalFee,
            @JsonKey(name: 'total_profit') String? totalProfit,
            @JsonKey(name: 'total_rebate') int? totalRebate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InviteeListItemV3() when $default != null:
        return $default(_that.accountId, _that.nickname, _that.createdAt,
            _that.totalFee, _that.totalProfit, _that.totalRebate);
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'createdAt') String? createdAt,
            @JsonKey(name: 'total_fee') String? totalFee,
            @JsonKey(name: 'total_profit') String? totalProfit,
            @JsonKey(name: 'total_rebate') int? totalRebate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InviteeListItemV3():
        return $default(_that.accountId, _that.nickname, _that.createdAt,
            _that.totalFee, _that.totalProfit, _that.totalRebate);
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'createdAt') String? createdAt,
            @JsonKey(name: 'total_fee') String? totalFee,
            @JsonKey(name: 'total_profit') String? totalProfit,
            @JsonKey(name: 'total_rebate') int? totalRebate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InviteeListItemV3() when $default != null:
        return $default(_that.accountId, _that.nickname, _that.createdAt,
            _that.totalFee, _that.totalProfit, _that.totalRebate);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _InviteeListItemV3 implements InviteeListItemV3 {
  const _InviteeListItemV3(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'nickname') this.nickname,
      @JsonKey(name: 'createdAt') this.createdAt,
      @JsonKey(name: 'total_fee') this.totalFee,
      @JsonKey(name: 'total_profit') this.totalProfit,
      @JsonKey(name: 'total_rebate') this.totalRebate});
  factory _InviteeListItemV3.fromJson(Map<String, dynamic> json) =>
      _$InviteeListItemV3FromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'nickname')
  final String? nickname;
  @override
  @JsonKey(name: 'createdAt')
  final String? createdAt;
  @override
  @JsonKey(name: 'total_fee')
  final String? totalFee;
  @override
  @JsonKey(name: 'total_profit')
  final String? totalProfit;
  @override
  @JsonKey(name: 'total_rebate')
  final int? totalRebate;

  /// Create a copy of InviteeListItemV3
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InviteeListItemV3CopyWith<_InviteeListItemV3> get copyWith =>
      __$InviteeListItemV3CopyWithImpl<_InviteeListItemV3>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$InviteeListItemV3ToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InviteeListItemV3 &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.totalFee, totalFee) ||
                other.totalFee == totalFee) &&
            (identical(other.totalProfit, totalProfit) ||
                other.totalProfit == totalProfit) &&
            (identical(other.totalRebate, totalRebate) ||
                other.totalRebate == totalRebate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, nickname, createdAt,
      totalFee, totalProfit, totalRebate);

  @override
  String toString() {
    return 'InviteeListItemV3(accountId: $accountId, nickname: $nickname, createdAt: $createdAt, totalFee: $totalFee, totalProfit: $totalProfit, totalRebate: $totalRebate)';
  }
}

/// @nodoc
abstract mixin class _$InviteeListItemV3CopyWith<$Res>
    implements $InviteeListItemV3CopyWith<$Res> {
  factory _$InviteeListItemV3CopyWith(
          _InviteeListItemV3 value, $Res Function(_InviteeListItemV3) _then) =
      __$InviteeListItemV3CopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'nickname') String? nickname,
      @JsonKey(name: 'createdAt') String? createdAt,
      @JsonKey(name: 'total_fee') String? totalFee,
      @JsonKey(name: 'total_profit') String? totalProfit,
      @JsonKey(name: 'total_rebate') int? totalRebate});
}

/// @nodoc
class __$InviteeListItemV3CopyWithImpl<$Res>
    implements _$InviteeListItemV3CopyWith<$Res> {
  __$InviteeListItemV3CopyWithImpl(this._self, this._then);

  final _InviteeListItemV3 _self;
  final $Res Function(_InviteeListItemV3) _then;

  /// Create a copy of InviteeListItemV3
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? nickname = freezed,
    Object? createdAt = freezed,
    Object? totalFee = freezed,
    Object? totalProfit = freezed,
    Object? totalRebate = freezed,
  }) {
    return _then(_InviteeListItemV3(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      totalFee: freezed == totalFee
          ? _self.totalFee
          : totalFee // ignore: cast_nullable_to_non_nullable
              as String?,
      totalProfit: freezed == totalProfit
          ? _self.totalProfit
          : totalProfit // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebate: freezed == totalRebate
          ? _self.totalRebate
          : totalRebate // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
