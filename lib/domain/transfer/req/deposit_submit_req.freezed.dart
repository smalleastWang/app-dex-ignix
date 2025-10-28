// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deposit_submit_req.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DepositSubmitReq {
  @JsonKey(name: 'chain_coin_list')
  List<ChainCoinReq> get list;

  /// Create a copy of DepositSubmitReq
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DepositSubmitReqCopyWith<DepositSubmitReq> get copyWith =>
      _$DepositSubmitReqCopyWithImpl<DepositSubmitReq>(
          this as DepositSubmitReq, _$identity);

  /// Serializes this DepositSubmitReq to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DepositSubmitReq &&
            const DeepCollectionEquality().equals(other.list, list));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(list));

  @override
  String toString() {
    return 'DepositSubmitReq(list: $list)';
  }
}

/// @nodoc
abstract mixin class $DepositSubmitReqCopyWith<$Res> {
  factory $DepositSubmitReqCopyWith(
          DepositSubmitReq value, $Res Function(DepositSubmitReq) _then) =
      _$DepositSubmitReqCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'chain_coin_list') List<ChainCoinReq> list});
}

/// @nodoc
class _$DepositSubmitReqCopyWithImpl<$Res>
    implements $DepositSubmitReqCopyWith<$Res> {
  _$DepositSubmitReqCopyWithImpl(this._self, this._then);

  final DepositSubmitReq _self;
  final $Res Function(DepositSubmitReq) _then;

  /// Create a copy of DepositSubmitReq
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = null,
  }) {
    return _then(_self.copyWith(
      list: null == list
          ? _self.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ChainCoinReq>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _DepositSubmitReq implements DepositSubmitReq {
  const _DepositSubmitReq(
      {@JsonKey(name: 'chain_coin_list')
      required final List<ChainCoinReq> list})
      : _list = list;
  factory _DepositSubmitReq.fromJson(Map<String, dynamic> json) =>
      _$DepositSubmitReqFromJson(json);

  final List<ChainCoinReq> _list;
  @override
  @JsonKey(name: 'chain_coin_list')
  List<ChainCoinReq> get list {
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_list);
  }

  /// Create a copy of DepositSubmitReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DepositSubmitReqCopyWith<_DepositSubmitReq> get copyWith =>
      __$DepositSubmitReqCopyWithImpl<_DepositSubmitReq>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DepositSubmitReqToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DepositSubmitReq &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @override
  String toString() {
    return 'DepositSubmitReq(list: $list)';
  }
}

/// @nodoc
abstract mixin class _$DepositSubmitReqCopyWith<$Res>
    implements $DepositSubmitReqCopyWith<$Res> {
  factory _$DepositSubmitReqCopyWith(
          _DepositSubmitReq value, $Res Function(_DepositSubmitReq) _then) =
      __$DepositSubmitReqCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'chain_coin_list') List<ChainCoinReq> list});
}

/// @nodoc
class __$DepositSubmitReqCopyWithImpl<$Res>
    implements _$DepositSubmitReqCopyWith<$Res> {
  __$DepositSubmitReqCopyWithImpl(this._self, this._then);

  final _DepositSubmitReq _self;
  final $Res Function(_DepositSubmitReq) _then;

  /// Create a copy of DepositSubmitReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? list = null,
  }) {
    return _then(_DepositSubmitReq(
      list: null == list
          ? _self._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ChainCoinReq>,
    ));
  }
}

/// @nodoc
mixin _$ChainCoinReq {
  @JsonKey(name: 'chain_id')
  int get chainId;
  @JsonKey(name: 'coin_code')
  String get coinCode;

  /// Create a copy of ChainCoinReq
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChainCoinReqCopyWith<ChainCoinReq> get copyWith =>
      _$ChainCoinReqCopyWithImpl<ChainCoinReq>(
          this as ChainCoinReq, _$identity);

  /// Serializes this ChainCoinReq to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChainCoinReq &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, chainId, coinCode);

  @override
  String toString() {
    return 'ChainCoinReq(chainId: $chainId, coinCode: $coinCode)';
  }
}

/// @nodoc
abstract mixin class $ChainCoinReqCopyWith<$Res> {
  factory $ChainCoinReqCopyWith(
          ChainCoinReq value, $Res Function(ChainCoinReq) _then) =
      _$ChainCoinReqCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'chain_id') int chainId,
      @JsonKey(name: 'coin_code') String coinCode});
}

/// @nodoc
class _$ChainCoinReqCopyWithImpl<$Res> implements $ChainCoinReqCopyWith<$Res> {
  _$ChainCoinReqCopyWithImpl(this._self, this._then);

  final ChainCoinReq _self;
  final $Res Function(ChainCoinReq) _then;

  /// Create a copy of ChainCoinReq
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chainId = null,
    Object? coinCode = null,
  }) {
    return _then(_self.copyWith(
      chainId: null == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ChainCoinReq implements ChainCoinReq {
  const _ChainCoinReq(
      {@JsonKey(name: 'chain_id') required this.chainId,
      @JsonKey(name: 'coin_code') required this.coinCode});
  factory _ChainCoinReq.fromJson(Map<String, dynamic> json) =>
      _$ChainCoinReqFromJson(json);

  @override
  @JsonKey(name: 'chain_id')
  final int chainId;
  @override
  @JsonKey(name: 'coin_code')
  final String coinCode;

  /// Create a copy of ChainCoinReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChainCoinReqCopyWith<_ChainCoinReq> get copyWith =>
      __$ChainCoinReqCopyWithImpl<_ChainCoinReq>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChainCoinReqToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChainCoinReq &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, chainId, coinCode);

  @override
  String toString() {
    return 'ChainCoinReq(chainId: $chainId, coinCode: $coinCode)';
  }
}

/// @nodoc
abstract mixin class _$ChainCoinReqCopyWith<$Res>
    implements $ChainCoinReqCopyWith<$Res> {
  factory _$ChainCoinReqCopyWith(
          _ChainCoinReq value, $Res Function(_ChainCoinReq) _then) =
      __$ChainCoinReqCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'chain_id') int chainId,
      @JsonKey(name: 'coin_code') String coinCode});
}

/// @nodoc
class __$ChainCoinReqCopyWithImpl<$Res>
    implements _$ChainCoinReqCopyWith<$Res> {
  __$ChainCoinReqCopyWithImpl(this._self, this._then);

  final _ChainCoinReq _self;
  final $Res Function(_ChainCoinReq) _then;

  /// Create a copy of ChainCoinReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chainId = null,
    Object? coinCode = null,
  }) {
    return _then(_ChainCoinReq(
      chainId: null == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
