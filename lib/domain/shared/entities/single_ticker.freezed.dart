// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'single_ticker.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SingleTicker {
  @JsonKey(name: 'h')
  String? get h;
  @JsonKey(name: 'l')
  String? get l;
  @JsonKey(name: 'o')
  String? get o;
  @JsonKey(name: 'c')
  String? get c;
  @JsonKey(name: 'p1')
  String? get p1;
  @JsonKey(name: 'ffFee')
  String? get ffFee;
  @JsonKey(name: 't')
  int? get t;
  @JsonKey(name: 'pid')
  int? get pid;
  @JsonKey(name: 'v24')
  String? get v24;
  @JsonKey(name: 'ol')
  String? get ol;
  @JsonKey(name: 'sl')
  String? get sl;
  @JsonKey(name: 'tr')
  String? get tr;
  @JsonKey(name: 'ff')
  String? get ff;
  @JsonKey(name: 'o_limit')
  String? get oLimit;
  @JsonKey(name: 'ms')
  String? get ms; // defined in app local, not server response field
  @JsonKey(name: 'pairId')
  String? get pairId;

  /// Create a copy of SingleTicker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SingleTickerCopyWith<SingleTicker> get copyWith =>
      _$SingleTickerCopyWithImpl<SingleTicker>(
          this as SingleTicker, _$identity);

  /// Serializes this SingleTicker to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SingleTicker &&
            (identical(other.h, h) || other.h == h) &&
            (identical(other.l, l) || other.l == l) &&
            (identical(other.o, o) || other.o == o) &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.p1, p1) || other.p1 == p1) &&
            (identical(other.ffFee, ffFee) || other.ffFee == ffFee) &&
            (identical(other.t, t) || other.t == t) &&
            (identical(other.pid, pid) || other.pid == pid) &&
            (identical(other.v24, v24) || other.v24 == v24) &&
            (identical(other.ol, ol) || other.ol == ol) &&
            (identical(other.sl, sl) || other.sl == sl) &&
            (identical(other.tr, tr) || other.tr == tr) &&
            (identical(other.ff, ff) || other.ff == ff) &&
            (identical(other.oLimit, oLimit) || other.oLimit == oLimit) &&
            (identical(other.ms, ms) || other.ms == ms) &&
            (identical(other.pairId, pairId) || other.pairId == pairId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, h, l, o, c, p1, ffFee, t, pid,
      v24, ol, sl, tr, ff, oLimit, ms, pairId);

  @override
  String toString() {
    return 'SingleTicker(h: $h, l: $l, o: $o, c: $c, p1: $p1, ffFee: $ffFee, t: $t, pid: $pid, v24: $v24, ol: $ol, sl: $sl, tr: $tr, ff: $ff, oLimit: $oLimit, ms: $ms, pairId: $pairId)';
  }
}

/// @nodoc
abstract mixin class $SingleTickerCopyWith<$Res> {
  factory $SingleTickerCopyWith(
          SingleTicker value, $Res Function(SingleTicker) _then) =
      _$SingleTickerCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'h') String? h,
      @JsonKey(name: 'l') String? l,
      @JsonKey(name: 'o') String? o,
      @JsonKey(name: 'c') String? c,
      @JsonKey(name: 'p1') String? p1,
      @JsonKey(name: 'ffFee') String? ffFee,
      @JsonKey(name: 't') int? t,
      @JsonKey(name: 'pid') int? pid,
      @JsonKey(name: 'v24') String? v24,
      @JsonKey(name: 'ol') String? ol,
      @JsonKey(name: 'sl') String? sl,
      @JsonKey(name: 'tr') String? tr,
      @JsonKey(name: 'ff') String? ff,
      @JsonKey(name: 'o_limit') String? oLimit,
      @JsonKey(name: 'ms') String? ms,
      @JsonKey(name: 'pairId') String? pairId});
}

/// @nodoc
class _$SingleTickerCopyWithImpl<$Res> implements $SingleTickerCopyWith<$Res> {
  _$SingleTickerCopyWithImpl(this._self, this._then);

  final SingleTicker _self;
  final $Res Function(SingleTicker) _then;

  /// Create a copy of SingleTicker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? h = freezed,
    Object? l = freezed,
    Object? o = freezed,
    Object? c = freezed,
    Object? p1 = freezed,
    Object? ffFee = freezed,
    Object? t = freezed,
    Object? pid = freezed,
    Object? v24 = freezed,
    Object? ol = freezed,
    Object? sl = freezed,
    Object? tr = freezed,
    Object? ff = freezed,
    Object? oLimit = freezed,
    Object? ms = freezed,
    Object? pairId = freezed,
  }) {
    return _then(_self.copyWith(
      h: freezed == h
          ? _self.h
          : h // ignore: cast_nullable_to_non_nullable
              as String?,
      l: freezed == l
          ? _self.l
          : l // ignore: cast_nullable_to_non_nullable
              as String?,
      o: freezed == o
          ? _self.o
          : o // ignore: cast_nullable_to_non_nullable
              as String?,
      c: freezed == c
          ? _self.c
          : c // ignore: cast_nullable_to_non_nullable
              as String?,
      p1: freezed == p1
          ? _self.p1
          : p1 // ignore: cast_nullable_to_non_nullable
              as String?,
      ffFee: freezed == ffFee
          ? _self.ffFee
          : ffFee // ignore: cast_nullable_to_non_nullable
              as String?,
      t: freezed == t
          ? _self.t
          : t // ignore: cast_nullable_to_non_nullable
              as int?,
      pid: freezed == pid
          ? _self.pid
          : pid // ignore: cast_nullable_to_non_nullable
              as int?,
      v24: freezed == v24
          ? _self.v24
          : v24 // ignore: cast_nullable_to_non_nullable
              as String?,
      ol: freezed == ol
          ? _self.ol
          : ol // ignore: cast_nullable_to_non_nullable
              as String?,
      sl: freezed == sl
          ? _self.sl
          : sl // ignore: cast_nullable_to_non_nullable
              as String?,
      tr: freezed == tr
          ? _self.tr
          : tr // ignore: cast_nullable_to_non_nullable
              as String?,
      ff: freezed == ff
          ? _self.ff
          : ff // ignore: cast_nullable_to_non_nullable
              as String?,
      oLimit: freezed == oLimit
          ? _self.oLimit
          : oLimit // ignore: cast_nullable_to_non_nullable
              as String?,
      ms: freezed == ms
          ? _self.ms
          : ms // ignore: cast_nullable_to_non_nullable
              as String?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SingleTicker].
extension SingleTickerPatterns on SingleTicker {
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
    TResult Function(_SingleTicker value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SingleTicker() when $default != null:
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
    TResult Function(_SingleTicker value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SingleTicker():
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
    TResult? Function(_SingleTicker value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SingleTicker() when $default != null:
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
            @JsonKey(name: 'h') String? h,
            @JsonKey(name: 'l') String? l,
            @JsonKey(name: 'o') String? o,
            @JsonKey(name: 'c') String? c,
            @JsonKey(name: 'p1') String? p1,
            @JsonKey(name: 'ffFee') String? ffFee,
            @JsonKey(name: 't') int? t,
            @JsonKey(name: 'pid') int? pid,
            @JsonKey(name: 'v24') String? v24,
            @JsonKey(name: 'ol') String? ol,
            @JsonKey(name: 'sl') String? sl,
            @JsonKey(name: 'tr') String? tr,
            @JsonKey(name: 'ff') String? ff,
            @JsonKey(name: 'o_limit') String? oLimit,
            @JsonKey(name: 'ms') String? ms,
            @JsonKey(name: 'pairId') String? pairId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SingleTicker() when $default != null:
        return $default(
            _that.h,
            _that.l,
            _that.o,
            _that.c,
            _that.p1,
            _that.ffFee,
            _that.t,
            _that.pid,
            _that.v24,
            _that.ol,
            _that.sl,
            _that.tr,
            _that.ff,
            _that.oLimit,
            _that.ms,
            _that.pairId);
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
            @JsonKey(name: 'h') String? h,
            @JsonKey(name: 'l') String? l,
            @JsonKey(name: 'o') String? o,
            @JsonKey(name: 'c') String? c,
            @JsonKey(name: 'p1') String? p1,
            @JsonKey(name: 'ffFee') String? ffFee,
            @JsonKey(name: 't') int? t,
            @JsonKey(name: 'pid') int? pid,
            @JsonKey(name: 'v24') String? v24,
            @JsonKey(name: 'ol') String? ol,
            @JsonKey(name: 'sl') String? sl,
            @JsonKey(name: 'tr') String? tr,
            @JsonKey(name: 'ff') String? ff,
            @JsonKey(name: 'o_limit') String? oLimit,
            @JsonKey(name: 'ms') String? ms,
            @JsonKey(name: 'pairId') String? pairId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SingleTicker():
        return $default(
            _that.h,
            _that.l,
            _that.o,
            _that.c,
            _that.p1,
            _that.ffFee,
            _that.t,
            _that.pid,
            _that.v24,
            _that.ol,
            _that.sl,
            _that.tr,
            _that.ff,
            _that.oLimit,
            _that.ms,
            _that.pairId);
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
            @JsonKey(name: 'h') String? h,
            @JsonKey(name: 'l') String? l,
            @JsonKey(name: 'o') String? o,
            @JsonKey(name: 'c') String? c,
            @JsonKey(name: 'p1') String? p1,
            @JsonKey(name: 'ffFee') String? ffFee,
            @JsonKey(name: 't') int? t,
            @JsonKey(name: 'pid') int? pid,
            @JsonKey(name: 'v24') String? v24,
            @JsonKey(name: 'ol') String? ol,
            @JsonKey(name: 'sl') String? sl,
            @JsonKey(name: 'tr') String? tr,
            @JsonKey(name: 'ff') String? ff,
            @JsonKey(name: 'o_limit') String? oLimit,
            @JsonKey(name: 'ms') String? ms,
            @JsonKey(name: 'pairId') String? pairId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SingleTicker() when $default != null:
        return $default(
            _that.h,
            _that.l,
            _that.o,
            _that.c,
            _that.p1,
            _that.ffFee,
            _that.t,
            _that.pid,
            _that.v24,
            _that.ol,
            _that.sl,
            _that.tr,
            _that.ff,
            _that.oLimit,
            _that.ms,
            _that.pairId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SingleTicker implements SingleTicker {
  const _SingleTicker(
      {@JsonKey(name: 'h') this.h,
      @JsonKey(name: 'l') this.l,
      @JsonKey(name: 'o') this.o,
      @JsonKey(name: 'c') this.c,
      @JsonKey(name: 'p1') this.p1,
      @JsonKey(name: 'ffFee') this.ffFee,
      @JsonKey(name: 't') this.t,
      @JsonKey(name: 'pid') this.pid,
      @JsonKey(name: 'v24') this.v24,
      @JsonKey(name: 'ol') this.ol,
      @JsonKey(name: 'sl') this.sl,
      @JsonKey(name: 'tr') this.tr,
      @JsonKey(name: 'ff') this.ff,
      @JsonKey(name: 'o_limit') this.oLimit,
      @JsonKey(name: 'ms') this.ms,
      @JsonKey(name: 'pairId') this.pairId});
  factory _SingleTicker.fromJson(Map<String, dynamic> json) =>
      _$SingleTickerFromJson(json);

  @override
  @JsonKey(name: 'h')
  final String? h;
  @override
  @JsonKey(name: 'l')
  final String? l;
  @override
  @JsonKey(name: 'o')
  final String? o;
  @override
  @JsonKey(name: 'c')
  final String? c;
  @override
  @JsonKey(name: 'p1')
  final String? p1;
  @override
  @JsonKey(name: 'ffFee')
  final String? ffFee;
  @override
  @JsonKey(name: 't')
  final int? t;
  @override
  @JsonKey(name: 'pid')
  final int? pid;
  @override
  @JsonKey(name: 'v24')
  final String? v24;
  @override
  @JsonKey(name: 'ol')
  final String? ol;
  @override
  @JsonKey(name: 'sl')
  final String? sl;
  @override
  @JsonKey(name: 'tr')
  final String? tr;
  @override
  @JsonKey(name: 'ff')
  final String? ff;
  @override
  @JsonKey(name: 'o_limit')
  final String? oLimit;
  @override
  @JsonKey(name: 'ms')
  final String? ms;
// defined in app local, not server response field
  @override
  @JsonKey(name: 'pairId')
  final String? pairId;

  /// Create a copy of SingleTicker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SingleTickerCopyWith<_SingleTicker> get copyWith =>
      __$SingleTickerCopyWithImpl<_SingleTicker>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SingleTickerToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SingleTicker &&
            (identical(other.h, h) || other.h == h) &&
            (identical(other.l, l) || other.l == l) &&
            (identical(other.o, o) || other.o == o) &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.p1, p1) || other.p1 == p1) &&
            (identical(other.ffFee, ffFee) || other.ffFee == ffFee) &&
            (identical(other.t, t) || other.t == t) &&
            (identical(other.pid, pid) || other.pid == pid) &&
            (identical(other.v24, v24) || other.v24 == v24) &&
            (identical(other.ol, ol) || other.ol == ol) &&
            (identical(other.sl, sl) || other.sl == sl) &&
            (identical(other.tr, tr) || other.tr == tr) &&
            (identical(other.ff, ff) || other.ff == ff) &&
            (identical(other.oLimit, oLimit) || other.oLimit == oLimit) &&
            (identical(other.ms, ms) || other.ms == ms) &&
            (identical(other.pairId, pairId) || other.pairId == pairId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, h, l, o, c, p1, ffFee, t, pid,
      v24, ol, sl, tr, ff, oLimit, ms, pairId);

  @override
  String toString() {
    return 'SingleTicker(h: $h, l: $l, o: $o, c: $c, p1: $p1, ffFee: $ffFee, t: $t, pid: $pid, v24: $v24, ol: $ol, sl: $sl, tr: $tr, ff: $ff, oLimit: $oLimit, ms: $ms, pairId: $pairId)';
  }
}

/// @nodoc
abstract mixin class _$SingleTickerCopyWith<$Res>
    implements $SingleTickerCopyWith<$Res> {
  factory _$SingleTickerCopyWith(
          _SingleTicker value, $Res Function(_SingleTicker) _then) =
      __$SingleTickerCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'h') String? h,
      @JsonKey(name: 'l') String? l,
      @JsonKey(name: 'o') String? o,
      @JsonKey(name: 'c') String? c,
      @JsonKey(name: 'p1') String? p1,
      @JsonKey(name: 'ffFee') String? ffFee,
      @JsonKey(name: 't') int? t,
      @JsonKey(name: 'pid') int? pid,
      @JsonKey(name: 'v24') String? v24,
      @JsonKey(name: 'ol') String? ol,
      @JsonKey(name: 'sl') String? sl,
      @JsonKey(name: 'tr') String? tr,
      @JsonKey(name: 'ff') String? ff,
      @JsonKey(name: 'o_limit') String? oLimit,
      @JsonKey(name: 'ms') String? ms,
      @JsonKey(name: 'pairId') String? pairId});
}

/// @nodoc
class __$SingleTickerCopyWithImpl<$Res>
    implements _$SingleTickerCopyWith<$Res> {
  __$SingleTickerCopyWithImpl(this._self, this._then);

  final _SingleTicker _self;
  final $Res Function(_SingleTicker) _then;

  /// Create a copy of SingleTicker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? h = freezed,
    Object? l = freezed,
    Object? o = freezed,
    Object? c = freezed,
    Object? p1 = freezed,
    Object? ffFee = freezed,
    Object? t = freezed,
    Object? pid = freezed,
    Object? v24 = freezed,
    Object? ol = freezed,
    Object? sl = freezed,
    Object? tr = freezed,
    Object? ff = freezed,
    Object? oLimit = freezed,
    Object? ms = freezed,
    Object? pairId = freezed,
  }) {
    return _then(_SingleTicker(
      h: freezed == h
          ? _self.h
          : h // ignore: cast_nullable_to_non_nullable
              as String?,
      l: freezed == l
          ? _self.l
          : l // ignore: cast_nullable_to_non_nullable
              as String?,
      o: freezed == o
          ? _self.o
          : o // ignore: cast_nullable_to_non_nullable
              as String?,
      c: freezed == c
          ? _self.c
          : c // ignore: cast_nullable_to_non_nullable
              as String?,
      p1: freezed == p1
          ? _self.p1
          : p1 // ignore: cast_nullable_to_non_nullable
              as String?,
      ffFee: freezed == ffFee
          ? _self.ffFee
          : ffFee // ignore: cast_nullable_to_non_nullable
              as String?,
      t: freezed == t
          ? _self.t
          : t // ignore: cast_nullable_to_non_nullable
              as int?,
      pid: freezed == pid
          ? _self.pid
          : pid // ignore: cast_nullable_to_non_nullable
              as int?,
      v24: freezed == v24
          ? _self.v24
          : v24 // ignore: cast_nullable_to_non_nullable
              as String?,
      ol: freezed == ol
          ? _self.ol
          : ol // ignore: cast_nullable_to_non_nullable
              as String?,
      sl: freezed == sl
          ? _self.sl
          : sl // ignore: cast_nullable_to_non_nullable
              as String?,
      tr: freezed == tr
          ? _self.tr
          : tr // ignore: cast_nullable_to_non_nullable
              as String?,
      ff: freezed == ff
          ? _self.ff
          : ff // ignore: cast_nullable_to_non_nullable
              as String?,
      oLimit: freezed == oLimit
          ? _self.oLimit
          : oLimit // ignore: cast_nullable_to_non_nullable
              as String?,
      ms: freezed == ms
          ? _self.ms
          : ms // ignore: cast_nullable_to_non_nullable
              as String?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
