// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_chain_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CoinChainItem {
  @JsonKey(name: 'id')
  int? get id;
  @JsonKey(name: 'name')
  String? get name;
  @JsonKey(name: 'address')
  String? get address;

  /// Create a copy of CoinChainItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CoinChainItemCopyWith<CoinChainItem> get copyWith =>
      _$CoinChainItemCopyWithImpl<CoinChainItem>(
          this as CoinChainItem, _$identity);

  /// Serializes this CoinChainItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CoinChainItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, address);

  @override
  String toString() {
    return 'CoinChainItem(id: $id, name: $name, address: $address)';
  }
}

/// @nodoc
abstract mixin class $CoinChainItemCopyWith<$Res> {
  factory $CoinChainItemCopyWith(
          CoinChainItem value, $Res Function(CoinChainItem) _then) =
      _$CoinChainItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'name') String? name,
      @JsonKey(name: 'address') String? address});
}

/// @nodoc
class _$CoinChainItemCopyWithImpl<$Res>
    implements $CoinChainItemCopyWith<$Res> {
  _$CoinChainItemCopyWithImpl(this._self, this._then);

  final CoinChainItem _self;
  final $Res Function(CoinChainItem) _then;

  /// Create a copy of CoinChainItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? address = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CoinChainItem implements CoinChainItem {
  const _CoinChainItem(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'name') this.name,
      @JsonKey(name: 'address') this.address});
  factory _CoinChainItem.fromJson(Map<String, dynamic> json) =>
      _$CoinChainItemFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'address')
  final String? address;

  /// Create a copy of CoinChainItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CoinChainItemCopyWith<_CoinChainItem> get copyWith =>
      __$CoinChainItemCopyWithImpl<_CoinChainItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CoinChainItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CoinChainItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, address);

  @override
  String toString() {
    return 'CoinChainItem(id: $id, name: $name, address: $address)';
  }
}

/// @nodoc
abstract mixin class _$CoinChainItemCopyWith<$Res>
    implements $CoinChainItemCopyWith<$Res> {
  factory _$CoinChainItemCopyWith(
          _CoinChainItem value, $Res Function(_CoinChainItem) _then) =
      __$CoinChainItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'name') String? name,
      @JsonKey(name: 'address') String? address});
}

/// @nodoc
class __$CoinChainItemCopyWithImpl<$Res>
    implements _$CoinChainItemCopyWith<$Res> {
  __$CoinChainItemCopyWithImpl(this._self, this._then);

  final _CoinChainItem _self;
  final $Res Function(_CoinChainItem) _then;

  /// Create a copy of CoinChainItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? address = freezed,
  }) {
    return _then(_CoinChainItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
