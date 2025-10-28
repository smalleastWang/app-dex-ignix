// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_trade_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicTradeState {
  bool get hasLoadingPublicTrades;
  List<PublicTradeItem> get publicTrades;

  /// Create a copy of PublicTradeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicTradeStateCopyWith<PublicTradeState> get copyWith =>
      _$PublicTradeStateCopyWithImpl<PublicTradeState>(
          this as PublicTradeState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicTradeState &&
            (identical(other.hasLoadingPublicTrades, hasLoadingPublicTrades) ||
                other.hasLoadingPublicTrades == hasLoadingPublicTrades) &&
            const DeepCollectionEquality()
                .equals(other.publicTrades, publicTrades));
  }

  @override
  int get hashCode => Object.hash(runtimeType, hasLoadingPublicTrades,
      const DeepCollectionEquality().hash(publicTrades));

  @override
  String toString() {
    return 'PublicTradeState(hasLoadingPublicTrades: $hasLoadingPublicTrades, publicTrades: $publicTrades)';
  }
}

/// @nodoc
abstract mixin class $PublicTradeStateCopyWith<$Res> {
  factory $PublicTradeStateCopyWith(
          PublicTradeState value, $Res Function(PublicTradeState) _then) =
      _$PublicTradeStateCopyWithImpl;
  @useResult
  $Res call({bool hasLoadingPublicTrades, List<PublicTradeItem> publicTrades});
}

/// @nodoc
class _$PublicTradeStateCopyWithImpl<$Res>
    implements $PublicTradeStateCopyWith<$Res> {
  _$PublicTradeStateCopyWithImpl(this._self, this._then);

  final PublicTradeState _self;
  final $Res Function(PublicTradeState) _then;

  /// Create a copy of PublicTradeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasLoadingPublicTrades = null,
    Object? publicTrades = null,
  }) {
    return _then(_self.copyWith(
      hasLoadingPublicTrades: null == hasLoadingPublicTrades
          ? _self.hasLoadingPublicTrades
          : hasLoadingPublicTrades // ignore: cast_nullable_to_non_nullable
              as bool,
      publicTrades: null == publicTrades
          ? _self.publicTrades
          : publicTrades // ignore: cast_nullable_to_non_nullable
              as List<PublicTradeItem>,
    ));
  }
}

/// @nodoc

class _PublicTradeState implements PublicTradeState {
  const _PublicTradeState(
      {this.hasLoadingPublicTrades = true,
      final List<PublicTradeItem> publicTrades = const []})
      : _publicTrades = publicTrades;

  @override
  @JsonKey()
  final bool hasLoadingPublicTrades;
  final List<PublicTradeItem> _publicTrades;
  @override
  @JsonKey()
  List<PublicTradeItem> get publicTrades {
    if (_publicTrades is EqualUnmodifiableListView) return _publicTrades;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_publicTrades);
  }

  /// Create a copy of PublicTradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicTradeStateCopyWith<_PublicTradeState> get copyWith =>
      __$PublicTradeStateCopyWithImpl<_PublicTradeState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicTradeState &&
            (identical(other.hasLoadingPublicTrades, hasLoadingPublicTrades) ||
                other.hasLoadingPublicTrades == hasLoadingPublicTrades) &&
            const DeepCollectionEquality()
                .equals(other._publicTrades, _publicTrades));
  }

  @override
  int get hashCode => Object.hash(runtimeType, hasLoadingPublicTrades,
      const DeepCollectionEquality().hash(_publicTrades));

  @override
  String toString() {
    return 'PublicTradeState(hasLoadingPublicTrades: $hasLoadingPublicTrades, publicTrades: $publicTrades)';
  }
}

/// @nodoc
abstract mixin class _$PublicTradeStateCopyWith<$Res>
    implements $PublicTradeStateCopyWith<$Res> {
  factory _$PublicTradeStateCopyWith(
          _PublicTradeState value, $Res Function(_PublicTradeState) _then) =
      __$PublicTradeStateCopyWithImpl;
  @override
  @useResult
  $Res call({bool hasLoadingPublicTrades, List<PublicTradeItem> publicTrades});
}

/// @nodoc
class __$PublicTradeStateCopyWithImpl<$Res>
    implements _$PublicTradeStateCopyWith<$Res> {
  __$PublicTradeStateCopyWithImpl(this._self, this._then);

  final _PublicTradeState _self;
  final $Res Function(_PublicTradeState) _then;

  /// Create a copy of PublicTradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? hasLoadingPublicTrades = null,
    Object? publicTrades = null,
  }) {
    return _then(_PublicTradeState(
      hasLoadingPublicTrades: null == hasLoadingPublicTrades
          ? _self.hasLoadingPublicTrades
          : hasLoadingPublicTrades // ignore: cast_nullable_to_non_nullable
              as bool,
      publicTrades: null == publicTrades
          ? _self._publicTrades
          : publicTrades // ignore: cast_nullable_to_non_nullable
              as List<PublicTradeItem>,
    ));
  }
}

// dart format on
