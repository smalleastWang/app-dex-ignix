// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_rank_account_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicRankAccountItem {
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'total_size')
  String? get totalSize;
  @JsonKey(name: 'total_pnl')
  String? get totalPnl;
  @JsonKey(name: 'user_name')
  String? get userName;

  /// Create a copy of PublicRankAccountItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicRankAccountItemCopyWith<PublicRankAccountItem> get copyWith =>
      _$PublicRankAccountItemCopyWithImpl<PublicRankAccountItem>(
          this as PublicRankAccountItem, _$identity);

  /// Serializes this PublicRankAccountItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicRankAccountItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.totalSize, totalSize) ||
                other.totalSize == totalSize) &&
            (identical(other.totalPnl, totalPnl) ||
                other.totalPnl == totalPnl) &&
            (identical(other.userName, userName) ||
                other.userName == userName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accountId, totalSize, totalPnl, userName);

  @override
  String toString() {
    return 'PublicRankAccountItem(accountId: $accountId, totalSize: $totalSize, totalPnl: $totalPnl, userName: $userName)';
  }
}

/// @nodoc
abstract mixin class $PublicRankAccountItemCopyWith<$Res> {
  factory $PublicRankAccountItemCopyWith(PublicRankAccountItem value,
          $Res Function(PublicRankAccountItem) _then) =
      _$PublicRankAccountItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'total_size') String? totalSize,
      @JsonKey(name: 'total_pnl') String? totalPnl,
      @JsonKey(name: 'user_name') String? userName});
}

/// @nodoc
class _$PublicRankAccountItemCopyWithImpl<$Res>
    implements $PublicRankAccountItemCopyWith<$Res> {
  _$PublicRankAccountItemCopyWithImpl(this._self, this._then);

  final PublicRankAccountItem _self;
  final $Res Function(PublicRankAccountItem) _then;

  /// Create a copy of PublicRankAccountItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? totalSize = freezed,
    Object? totalPnl = freezed,
    Object? userName = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      totalSize: freezed == totalSize
          ? _self.totalSize
          : totalSize // ignore: cast_nullable_to_non_nullable
              as String?,
      totalPnl: freezed == totalPnl
          ? _self.totalPnl
          : totalPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PublicRankAccountItem].
extension PublicRankAccountItemPatterns on PublicRankAccountItem {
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
    TResult Function(_PublicRankAccountItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicRankAccountItem() when $default != null:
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
    TResult Function(_PublicRankAccountItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicRankAccountItem():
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
    TResult? Function(_PublicRankAccountItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicRankAccountItem() when $default != null:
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
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'total_pnl') String? totalPnl,
            @JsonKey(name: 'user_name') String? userName)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicRankAccountItem() when $default != null:
        return $default(
            _that.accountId, _that.totalSize, _that.totalPnl, _that.userName);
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
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'total_pnl') String? totalPnl,
            @JsonKey(name: 'user_name') String? userName)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicRankAccountItem():
        return $default(
            _that.accountId, _that.totalSize, _that.totalPnl, _that.userName);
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
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'total_pnl') String? totalPnl,
            @JsonKey(name: 'user_name') String? userName)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicRankAccountItem() when $default != null:
        return $default(
            _that.accountId, _that.totalSize, _that.totalPnl, _that.userName);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PublicRankAccountItem implements PublicRankAccountItem {
  const _PublicRankAccountItem(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'total_size') this.totalSize,
      @JsonKey(name: 'total_pnl') this.totalPnl,
      @JsonKey(name: 'user_name') this.userName});
  factory _PublicRankAccountItem.fromJson(Map<String, dynamic> json) =>
      _$PublicRankAccountItemFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'total_size')
  final String? totalSize;
  @override
  @JsonKey(name: 'total_pnl')
  final String? totalPnl;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;

  /// Create a copy of PublicRankAccountItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicRankAccountItemCopyWith<_PublicRankAccountItem> get copyWith =>
      __$PublicRankAccountItemCopyWithImpl<_PublicRankAccountItem>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PublicRankAccountItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicRankAccountItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.totalSize, totalSize) ||
                other.totalSize == totalSize) &&
            (identical(other.totalPnl, totalPnl) ||
                other.totalPnl == totalPnl) &&
            (identical(other.userName, userName) ||
                other.userName == userName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accountId, totalSize, totalPnl, userName);

  @override
  String toString() {
    return 'PublicRankAccountItem(accountId: $accountId, totalSize: $totalSize, totalPnl: $totalPnl, userName: $userName)';
  }
}

/// @nodoc
abstract mixin class _$PublicRankAccountItemCopyWith<$Res>
    implements $PublicRankAccountItemCopyWith<$Res> {
  factory _$PublicRankAccountItemCopyWith(_PublicRankAccountItem value,
          $Res Function(_PublicRankAccountItem) _then) =
      __$PublicRankAccountItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'total_size') String? totalSize,
      @JsonKey(name: 'total_pnl') String? totalPnl,
      @JsonKey(name: 'user_name') String? userName});
}

/// @nodoc
class __$PublicRankAccountItemCopyWithImpl<$Res>
    implements _$PublicRankAccountItemCopyWith<$Res> {
  __$PublicRankAccountItemCopyWithImpl(this._self, this._then);

  final _PublicRankAccountItem _self;
  final $Res Function(_PublicRankAccountItem) _then;

  /// Create a copy of PublicRankAccountItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? totalSize = freezed,
    Object? totalPnl = freezed,
    Object? userName = freezed,
  }) {
    return _then(_PublicRankAccountItem(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      totalSize: freezed == totalSize
          ? _self.totalSize
          : totalSize // ignore: cast_nullable_to_non_nullable
              as String?,
      totalPnl: freezed == totalPnl
          ? _self.totalPnl
          : totalPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
