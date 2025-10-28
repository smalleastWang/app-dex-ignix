// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'simple_ticker.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SimpleTicker {
  @JsonKey(name: 'c')
  String? get c;
  @JsonKey(name: 'p1')
  String? get p1;
  @JsonKey(name: 'pid')
  int? get pid;
  @JsonKey(name: 'key')
  String? get key;
  @JsonKey(name: 'ff')
  String? get ff;
  @JsonKey(name: 'config')
  Config? get config;

  /// Create a copy of SimpleTicker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SimpleTickerCopyWith<SimpleTicker> get copyWith =>
      _$SimpleTickerCopyWithImpl<SimpleTicker>(
          this as SimpleTicker, _$identity);

  /// Serializes this SimpleTicker to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SimpleTicker &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.p1, p1) || other.p1 == p1) &&
            (identical(other.pid, pid) || other.pid == pid) &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.ff, ff) || other.ff == ff) &&
            (identical(other.config, config) || other.config == config));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, c, p1, pid, key, ff, config);

  @override
  String toString() {
    return 'SimpleTicker(c: $c, p1: $p1, pid: $pid, key: $key, ff: $ff, config: $config)';
  }
}

/// @nodoc
abstract mixin class $SimpleTickerCopyWith<$Res> {
  factory $SimpleTickerCopyWith(
          SimpleTicker value, $Res Function(SimpleTicker) _then) =
      _$SimpleTickerCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'c') String? c,
      @JsonKey(name: 'p1') String? p1,
      @JsonKey(name: 'pid') int? pid,
      @JsonKey(name: 'key') String? key,
      @JsonKey(name: 'ff') String? ff,
      @JsonKey(name: 'config') Config? config});

  $ConfigCopyWith<$Res>? get config;
}

/// @nodoc
class _$SimpleTickerCopyWithImpl<$Res> implements $SimpleTickerCopyWith<$Res> {
  _$SimpleTickerCopyWithImpl(this._self, this._then);

  final SimpleTicker _self;
  final $Res Function(SimpleTicker) _then;

  /// Create a copy of SimpleTicker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? c = freezed,
    Object? p1 = freezed,
    Object? pid = freezed,
    Object? key = freezed,
    Object? ff = freezed,
    Object? config = freezed,
  }) {
    return _then(_self.copyWith(
      c: freezed == c
          ? _self.c
          : c // ignore: cast_nullable_to_non_nullable
              as String?,
      p1: freezed == p1
          ? _self.p1
          : p1 // ignore: cast_nullable_to_non_nullable
              as String?,
      pid: freezed == pid
          ? _self.pid
          : pid // ignore: cast_nullable_to_non_nullable
              as int?,
      key: freezed == key
          ? _self.key
          : key // ignore: cast_nullable_to_non_nullable
              as String?,
      ff: freezed == ff
          ? _self.ff
          : ff // ignore: cast_nullable_to_non_nullable
              as String?,
      config: freezed == config
          ? _self.config
          : config // ignore: cast_nullable_to_non_nullable
              as Config?,
    ));
  }

  /// Create a copy of SimpleTicker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
      return null;
    }

    return $ConfigCopyWith<$Res>(_self.config!, (value) {
      return _then(_self.copyWith(config: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _SimpleTicker implements SimpleTicker {
  const _SimpleTicker(
      {@JsonKey(name: 'c') this.c,
      @JsonKey(name: 'p1') this.p1,
      @JsonKey(name: 'pid') this.pid,
      @JsonKey(name: 'key') this.key,
      @JsonKey(name: 'ff') this.ff,
      @JsonKey(name: 'config') this.config});
  factory _SimpleTicker.fromJson(Map<String, dynamic> json) =>
      _$SimpleTickerFromJson(json);

  @override
  @JsonKey(name: 'c')
  final String? c;
  @override
  @JsonKey(name: 'p1')
  final String? p1;
  @override
  @JsonKey(name: 'pid')
  final int? pid;
  @override
  @JsonKey(name: 'key')
  final String? key;
  @override
  @JsonKey(name: 'ff')
  final String? ff;
  @override
  @JsonKey(name: 'config')
  final Config? config;

  /// Create a copy of SimpleTicker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SimpleTickerCopyWith<_SimpleTicker> get copyWith =>
      __$SimpleTickerCopyWithImpl<_SimpleTicker>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SimpleTickerToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SimpleTicker &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.p1, p1) || other.p1 == p1) &&
            (identical(other.pid, pid) || other.pid == pid) &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.ff, ff) || other.ff == ff) &&
            (identical(other.config, config) || other.config == config));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, c, p1, pid, key, ff, config);

  @override
  String toString() {
    return 'SimpleTicker(c: $c, p1: $p1, pid: $pid, key: $key, ff: $ff, config: $config)';
  }
}

/// @nodoc
abstract mixin class _$SimpleTickerCopyWith<$Res>
    implements $SimpleTickerCopyWith<$Res> {
  factory _$SimpleTickerCopyWith(
          _SimpleTicker value, $Res Function(_SimpleTicker) _then) =
      __$SimpleTickerCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'c') String? c,
      @JsonKey(name: 'p1') String? p1,
      @JsonKey(name: 'pid') int? pid,
      @JsonKey(name: 'key') String? key,
      @JsonKey(name: 'ff') String? ff,
      @JsonKey(name: 'config') Config? config});

  @override
  $ConfigCopyWith<$Res>? get config;
}

/// @nodoc
class __$SimpleTickerCopyWithImpl<$Res>
    implements _$SimpleTickerCopyWith<$Res> {
  __$SimpleTickerCopyWithImpl(this._self, this._then);

  final _SimpleTicker _self;
  final $Res Function(_SimpleTicker) _then;

  /// Create a copy of SimpleTicker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? c = freezed,
    Object? p1 = freezed,
    Object? pid = freezed,
    Object? key = freezed,
    Object? ff = freezed,
    Object? config = freezed,
  }) {
    return _then(_SimpleTicker(
      c: freezed == c
          ? _self.c
          : c // ignore: cast_nullable_to_non_nullable
              as String?,
      p1: freezed == p1
          ? _self.p1
          : p1 // ignore: cast_nullable_to_non_nullable
              as String?,
      pid: freezed == pid
          ? _self.pid
          : pid // ignore: cast_nullable_to_non_nullable
              as int?,
      key: freezed == key
          ? _self.key
          : key // ignore: cast_nullable_to_non_nullable
              as String?,
      ff: freezed == ff
          ? _self.ff
          : ff // ignore: cast_nullable_to_non_nullable
              as String?,
      config: freezed == config
          ? _self.config
          : config // ignore: cast_nullable_to_non_nullable
              as Config?,
    ));
  }

  /// Create a copy of SimpleTicker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
      return null;
    }

    return $ConfigCopyWith<$Res>(_self.config!, (value) {
      return _then(_self.copyWith(config: value));
    });
  }
}

/// @nodoc
mixin _$Config {
  @JsonKey(name: 'leverage')
  int? get leverage;

  /// Create a copy of Config
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConfigCopyWith<Config> get copyWith =>
      _$ConfigCopyWithImpl<Config>(this as Config, _$identity);

  /// Serializes this Config to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Config &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, leverage);

  @override
  String toString() {
    return 'Config(leverage: $leverage)';
  }
}

/// @nodoc
abstract mixin class $ConfigCopyWith<$Res> {
  factory $ConfigCopyWith(Config value, $Res Function(Config) _then) =
      _$ConfigCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'leverage') int? leverage});
}

/// @nodoc
class _$ConfigCopyWithImpl<$Res> implements $ConfigCopyWith<$Res> {
  _$ConfigCopyWithImpl(this._self, this._then);

  final Config _self;
  final $Res Function(Config) _then;

  /// Create a copy of Config
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leverage = freezed,
  }) {
    return _then(_self.copyWith(
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Config implements Config {
  const _Config({@JsonKey(name: 'leverage') this.leverage});
  factory _Config.fromJson(Map<String, dynamic> json) => _$ConfigFromJson(json);

  @override
  @JsonKey(name: 'leverage')
  final int? leverage;

  /// Create a copy of Config
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ConfigCopyWith<_Config> get copyWith =>
      __$ConfigCopyWithImpl<_Config>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ConfigToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Config &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, leverage);

  @override
  String toString() {
    return 'Config(leverage: $leverage)';
  }
}

/// @nodoc
abstract mixin class _$ConfigCopyWith<$Res> implements $ConfigCopyWith<$Res> {
  factory _$ConfigCopyWith(_Config value, $Res Function(_Config) _then) =
      __$ConfigCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'leverage') int? leverage});
}

/// @nodoc
class __$ConfigCopyWithImpl<$Res> implements _$ConfigCopyWith<$Res> {
  __$ConfigCopyWithImpl(this._self, this._then);

  final _Config _self;
  final $Res Function(_Config) _then;

  /// Create a copy of Config
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? leverage = freezed,
  }) {
    return _then(_Config(
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
