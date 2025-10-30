// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_req.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransferReq {
  @JsonKey(name: 'amount')
  String get amount;
  @JsonKey(name: 'coin_code')
  String get coinCode;
  @JsonKey(name: 'from_account_id')
  String get fromAccountId;
  @JsonKey(name: 'to_account_id')
  String get toAccountId;

  /// Create a copy of TransferReq
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransferReqCopyWith<TransferReq> get copyWith =>
      _$TransferReqCopyWithImpl<TransferReq>(this as TransferReq, _$identity);

  /// Serializes this TransferReq to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransferReq &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.fromAccountId, fromAccountId) ||
                other.fromAccountId == fromAccountId) &&
            (identical(other.toAccountId, toAccountId) ||
                other.toAccountId == toAccountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, amount, coinCode, fromAccountId, toAccountId);

  @override
  String toString() {
    return 'TransferReq(amount: $amount, coinCode: $coinCode, fromAccountId: $fromAccountId, toAccountId: $toAccountId)';
  }
}

/// @nodoc
abstract mixin class $TransferReqCopyWith<$Res> {
  factory $TransferReqCopyWith(
          TransferReq value, $Res Function(TransferReq) _then) =
      _$TransferReqCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'amount') String amount,
      @JsonKey(name: 'coin_code') String coinCode,
      @JsonKey(name: 'from_account_id') String fromAccountId,
      @JsonKey(name: 'to_account_id') String toAccountId});
}

/// @nodoc
class _$TransferReqCopyWithImpl<$Res> implements $TransferReqCopyWith<$Res> {
  _$TransferReqCopyWithImpl(this._self, this._then);

  final TransferReq _self;
  final $Res Function(TransferReq) _then;

  /// Create a copy of TransferReq
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? coinCode = null,
    Object? fromAccountId = null,
    Object? toAccountId = null,
  }) {
    return _then(_self.copyWith(
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      fromAccountId: null == fromAccountId
          ? _self.fromAccountId
          : fromAccountId // ignore: cast_nullable_to_non_nullable
              as String,
      toAccountId: null == toAccountId
          ? _self.toAccountId
          : toAccountId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [TransferReq].
extension TransferReqPatterns on TransferReq {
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
    TResult Function(_TransferReq value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransferReq() when $default != null:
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
    TResult Function(_TransferReq value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransferReq():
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
    TResult? Function(_TransferReq value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransferReq() when $default != null:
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
            @JsonKey(name: 'amount') String amount,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'from_account_id') String fromAccountId,
            @JsonKey(name: 'to_account_id') String toAccountId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransferReq() when $default != null:
        return $default(_that.amount, _that.coinCode, _that.fromAccountId,
            _that.toAccountId);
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
            @JsonKey(name: 'amount') String amount,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'from_account_id') String fromAccountId,
            @JsonKey(name: 'to_account_id') String toAccountId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransferReq():
        return $default(_that.amount, _that.coinCode, _that.fromAccountId,
            _that.toAccountId);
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
            @JsonKey(name: 'amount') String amount,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'from_account_id') String fromAccountId,
            @JsonKey(name: 'to_account_id') String toAccountId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransferReq() when $default != null:
        return $default(_that.amount, _that.coinCode, _that.fromAccountId,
            _that.toAccountId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TransferReq implements TransferReq {
  const _TransferReq(
      {@JsonKey(name: 'amount') required this.amount,
      @JsonKey(name: 'coin_code') required this.coinCode,
      @JsonKey(name: 'from_account_id') required this.fromAccountId,
      @JsonKey(name: 'to_account_id') required this.toAccountId});
  factory _TransferReq.fromJson(Map<String, dynamic> json) =>
      _$TransferReqFromJson(json);

  @override
  @JsonKey(name: 'amount')
  final String amount;
  @override
  @JsonKey(name: 'coin_code')
  final String coinCode;
  @override
  @JsonKey(name: 'from_account_id')
  final String fromAccountId;
  @override
  @JsonKey(name: 'to_account_id')
  final String toAccountId;

  /// Create a copy of TransferReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransferReqCopyWith<_TransferReq> get copyWith =>
      __$TransferReqCopyWithImpl<_TransferReq>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TransferReqToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransferReq &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.fromAccountId, fromAccountId) ||
                other.fromAccountId == fromAccountId) &&
            (identical(other.toAccountId, toAccountId) ||
                other.toAccountId == toAccountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, amount, coinCode, fromAccountId, toAccountId);

  @override
  String toString() {
    return 'TransferReq(amount: $amount, coinCode: $coinCode, fromAccountId: $fromAccountId, toAccountId: $toAccountId)';
  }
}

/// @nodoc
abstract mixin class _$TransferReqCopyWith<$Res>
    implements $TransferReqCopyWith<$Res> {
  factory _$TransferReqCopyWith(
          _TransferReq value, $Res Function(_TransferReq) _then) =
      __$TransferReqCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'amount') String amount,
      @JsonKey(name: 'coin_code') String coinCode,
      @JsonKey(name: 'from_account_id') String fromAccountId,
      @JsonKey(name: 'to_account_id') String toAccountId});
}

/// @nodoc
class __$TransferReqCopyWithImpl<$Res> implements _$TransferReqCopyWith<$Res> {
  __$TransferReqCopyWithImpl(this._self, this._then);

  final _TransferReq _self;
  final $Res Function(_TransferReq) _then;

  /// Create a copy of TransferReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? amount = null,
    Object? coinCode = null,
    Object? fromAccountId = null,
    Object? toAccountId = null,
  }) {
    return _then(_TransferReq(
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      fromAccountId: null == fromAccountId
          ? _self.fromAccountId
          : fromAccountId // ignore: cast_nullable_to_non_nullable
              as String,
      toAccountId: null == toAccountId
          ? _self.toAccountId
          : toAccountId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
