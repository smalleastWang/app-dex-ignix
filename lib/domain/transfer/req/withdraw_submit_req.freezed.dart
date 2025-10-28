// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
