// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'withdraw_submit_req.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WithdrawSubmitReq {
  /// --coincode
  @JsonKey(name: 'symbol')
  String? get symbol;

  /// --提现金额
  @JsonKey(name: 'amount')
  String? get amount;

  /// --选择的链id
  @JsonKey(name: 'chain_id')
  int? get chainId;

  ///   --提现地址
  @JsonKey(name: 'target_address')
  String? get targetAddress;

  /// --这个是针对ton链的 其它链为空
  @JsonKey(name: 'comment')
  String? get comment;

  /// Create a copy of WithdrawSubmitReq
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WithdrawSubmitReqCopyWith<WithdrawSubmitReq> get copyWith =>
      _$WithdrawSubmitReqCopyWithImpl<WithdrawSubmitReq>(
          this as WithdrawSubmitReq, _$identity);

  /// Serializes this WithdrawSubmitReq to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WithdrawSubmitReq &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.targetAddress, targetAddress) ||
                other.targetAddress == targetAddress) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, symbol, amount, chainId, targetAddress, comment);

  @override
  String toString() {
    return 'WithdrawSubmitReq(symbol: $symbol, amount: $amount, chainId: $chainId, targetAddress: $targetAddress, comment: $comment)';
  }
}

/// @nodoc
abstract mixin class $WithdrawSubmitReqCopyWith<$Res> {
  factory $WithdrawSubmitReqCopyWith(
          WithdrawSubmitReq value, $Res Function(WithdrawSubmitReq) _then) =
      _$WithdrawSubmitReqCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'amount') String? amount,
      @JsonKey(name: 'chain_id') int? chainId,
      @JsonKey(name: 'target_address') String? targetAddress,
      @JsonKey(name: 'comment') String? comment});
}

/// @nodoc
class _$WithdrawSubmitReqCopyWithImpl<$Res>
    implements $WithdrawSubmitReqCopyWith<$Res> {
  _$WithdrawSubmitReqCopyWithImpl(this._self, this._then);

  final WithdrawSubmitReq _self;
  final $Res Function(WithdrawSubmitReq) _then;

  /// Create a copy of WithdrawSubmitReq
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? symbol = freezed,
    Object? amount = freezed,
    Object? chainId = freezed,
    Object? targetAddress = freezed,
    Object? comment = freezed,
  }) {
    return _then(_self.copyWith(
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
      targetAddress: freezed == targetAddress
          ? _self.targetAddress
          : targetAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [WithdrawSubmitReq].
extension WithdrawSubmitReqPatterns on WithdrawSubmitReq {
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
    TResult Function(_WithdrawSubmitReq value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WithdrawSubmitReq() when $default != null:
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
    TResult Function(_WithdrawSubmitReq value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WithdrawSubmitReq():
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
    TResult? Function(_WithdrawSubmitReq value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WithdrawSubmitReq() when $default != null:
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'amount') String? amount,
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'target_address') String? targetAddress,
            @JsonKey(name: 'comment') String? comment)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WithdrawSubmitReq() when $default != null:
        return $default(_that.symbol, _that.amount, _that.chainId,
            _that.targetAddress, _that.comment);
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'amount') String? amount,
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'target_address') String? targetAddress,
            @JsonKey(name: 'comment') String? comment)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WithdrawSubmitReq():
        return $default(_that.symbol, _that.amount, _that.chainId,
            _that.targetAddress, _that.comment);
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'amount') String? amount,
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'target_address') String? targetAddress,
            @JsonKey(name: 'comment') String? comment)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WithdrawSubmitReq() when $default != null:
        return $default(_that.symbol, _that.amount, _that.chainId,
            _that.targetAddress, _that.comment);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _WithdrawSubmitReq implements WithdrawSubmitReq {
  const _WithdrawSubmitReq(
      {@JsonKey(name: 'symbol') this.symbol,
      @JsonKey(name: 'amount') this.amount,
      @JsonKey(name: 'chain_id') this.chainId,
      @JsonKey(name: 'target_address') this.targetAddress,
      @JsonKey(name: 'comment') this.comment});
  factory _WithdrawSubmitReq.fromJson(Map<String, dynamic> json) =>
      _$WithdrawSubmitReqFromJson(json);

  /// --coincode
  @override
  @JsonKey(name: 'symbol')
  final String? symbol;

  /// --提现金额
  @override
  @JsonKey(name: 'amount')
  final String? amount;

  /// --选择的链id
  @override
  @JsonKey(name: 'chain_id')
  final int? chainId;

  ///   --提现地址
  @override
  @JsonKey(name: 'target_address')
  final String? targetAddress;

  /// --这个是针对ton链的 其它链为空
  @override
  @JsonKey(name: 'comment')
  final String? comment;

  /// Create a copy of WithdrawSubmitReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WithdrawSubmitReqCopyWith<_WithdrawSubmitReq> get copyWith =>
      __$WithdrawSubmitReqCopyWithImpl<_WithdrawSubmitReq>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$WithdrawSubmitReqToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WithdrawSubmitReq &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.targetAddress, targetAddress) ||
                other.targetAddress == targetAddress) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, symbol, amount, chainId, targetAddress, comment);

  @override
  String toString() {
    return 'WithdrawSubmitReq(symbol: $symbol, amount: $amount, chainId: $chainId, targetAddress: $targetAddress, comment: $comment)';
  }
}

/// @nodoc
abstract mixin class _$WithdrawSubmitReqCopyWith<$Res>
    implements $WithdrawSubmitReqCopyWith<$Res> {
  factory _$WithdrawSubmitReqCopyWith(
          _WithdrawSubmitReq value, $Res Function(_WithdrawSubmitReq) _then) =
      __$WithdrawSubmitReqCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'amount') String? amount,
      @JsonKey(name: 'chain_id') int? chainId,
      @JsonKey(name: 'target_address') String? targetAddress,
      @JsonKey(name: 'comment') String? comment});
}

/// @nodoc
class __$WithdrawSubmitReqCopyWithImpl<$Res>
    implements _$WithdrawSubmitReqCopyWith<$Res> {
  __$WithdrawSubmitReqCopyWithImpl(this._self, this._then);

  final _WithdrawSubmitReq _self;
  final $Res Function(_WithdrawSubmitReq) _then;

  /// Create a copy of WithdrawSubmitReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? symbol = freezed,
    Object? amount = freezed,
    Object? chainId = freezed,
    Object? targetAddress = freezed,
    Object? comment = freezed,
  }) {
    return _then(_WithdrawSubmitReq(
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
      targetAddress: freezed == targetAddress
          ? _self.targetAddress
          : targetAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
