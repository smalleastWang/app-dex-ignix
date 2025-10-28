// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_update_open_order_tp_sl_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitUpdateOpenOrderTpSlResult {
  @JsonKey(name: 'request_id')
  String? get requestId;
  @JsonKey(name: 'account_id')
  String? get accountId;

  /// Create a copy of SubmitUpdateOpenOrderTpSlResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitUpdateOpenOrderTpSlResultCopyWith<SubmitUpdateOpenOrderTpSlResult>
      get copyWith => _$SubmitUpdateOpenOrderTpSlResultCopyWithImpl<
              SubmitUpdateOpenOrderTpSlResult>(
          this as SubmitUpdateOpenOrderTpSlResult, _$identity);

  /// Serializes this SubmitUpdateOpenOrderTpSlResult to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitUpdateOpenOrderTpSlResult &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, requestId, accountId);

  @override
  String toString() {
    return 'SubmitUpdateOpenOrderTpSlResult(requestId: $requestId, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class $SubmitUpdateOpenOrderTpSlResultCopyWith<$Res> {
  factory $SubmitUpdateOpenOrderTpSlResultCopyWith(
          SubmitUpdateOpenOrderTpSlResult value,
          $Res Function(SubmitUpdateOpenOrderTpSlResult) _then) =
      _$SubmitUpdateOpenOrderTpSlResultCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String? requestId,
      @JsonKey(name: 'account_id') String? accountId});
}

/// @nodoc
class _$SubmitUpdateOpenOrderTpSlResultCopyWithImpl<$Res>
    implements $SubmitUpdateOpenOrderTpSlResultCopyWith<$Res> {
  _$SubmitUpdateOpenOrderTpSlResultCopyWithImpl(this._self, this._then);

  final SubmitUpdateOpenOrderTpSlResult _self;
  final $Res Function(SubmitUpdateOpenOrderTpSlResult) _then;

  /// Create a copy of SubmitUpdateOpenOrderTpSlResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = freezed,
    Object? accountId = freezed,
  }) {
    return _then(_self.copyWith(
      requestId: freezed == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _SubmitUpdateOpenOrderTpSlResult
    implements SubmitUpdateOpenOrderTpSlResult {
  const _SubmitUpdateOpenOrderTpSlResult(
      {@JsonKey(name: 'request_id') this.requestId,
      @JsonKey(name: 'account_id') this.accountId});
  factory _SubmitUpdateOpenOrderTpSlResult.fromJson(
          Map<String, dynamic> json) =>
      _$SubmitUpdateOpenOrderTpSlResultFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final String? requestId;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;

  /// Create a copy of SubmitUpdateOpenOrderTpSlResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitUpdateOpenOrderTpSlResultCopyWith<_SubmitUpdateOpenOrderTpSlResult>
      get copyWith => __$SubmitUpdateOpenOrderTpSlResultCopyWithImpl<
          _SubmitUpdateOpenOrderTpSlResult>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitUpdateOpenOrderTpSlResultToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitUpdateOpenOrderTpSlResult &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, requestId, accountId);

  @override
  String toString() {
    return 'SubmitUpdateOpenOrderTpSlResult(requestId: $requestId, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class _$SubmitUpdateOpenOrderTpSlResultCopyWith<$Res>
    implements $SubmitUpdateOpenOrderTpSlResultCopyWith<$Res> {
  factory _$SubmitUpdateOpenOrderTpSlResultCopyWith(
          _SubmitUpdateOpenOrderTpSlResult value,
          $Res Function(_SubmitUpdateOpenOrderTpSlResult) _then) =
      __$SubmitUpdateOpenOrderTpSlResultCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String? requestId,
      @JsonKey(name: 'account_id') String? accountId});
}

/// @nodoc
class __$SubmitUpdateOpenOrderTpSlResultCopyWithImpl<$Res>
    implements _$SubmitUpdateOpenOrderTpSlResultCopyWith<$Res> {
  __$SubmitUpdateOpenOrderTpSlResultCopyWithImpl(this._self, this._then);

  final _SubmitUpdateOpenOrderTpSlResult _self;
  final $Res Function(_SubmitUpdateOpenOrderTpSlResult) _then;

  /// Create a copy of SubmitUpdateOpenOrderTpSlResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? requestId = freezed,
    Object? accountId = freezed,
  }) {
    return _then(_SubmitUpdateOpenOrderTpSlResult(
      requestId: freezed == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
