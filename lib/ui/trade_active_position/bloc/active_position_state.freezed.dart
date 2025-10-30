// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_position_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivePositionState {
  List<PositionItemWrap> get positions;
  bool get isShowCloseOrderConfirm;
  Message? get message;

  /// Create a copy of ActivePositionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivePositionStateCopyWith<ActivePositionState> get copyWith =>
      _$ActivePositionStateCopyWithImpl<ActivePositionState>(
          this as ActivePositionState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivePositionState &&
            const DeepCollectionEquality().equals(other.positions, positions) &&
            (identical(
                    other.isShowCloseOrderConfirm, isShowCloseOrderConfirm) ||
                other.isShowCloseOrderConfirm == isShowCloseOrderConfirm) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(positions),
      isShowCloseOrderConfirm,
      message);

  @override
  String toString() {
    return 'ActivePositionState(positions: $positions, isShowCloseOrderConfirm: $isShowCloseOrderConfirm, message: $message)';
  }
}

/// @nodoc
abstract mixin class $ActivePositionStateCopyWith<$Res> {
  factory $ActivePositionStateCopyWith(
          ActivePositionState value, $Res Function(ActivePositionState) _then) =
      _$ActivePositionStateCopyWithImpl;
  @useResult
  $Res call(
      {List<PositionItemWrap> positions,
      bool isShowCloseOrderConfirm,
      Message? message});

  $MessageCopyWith<$Res>? get message;
}

/// @nodoc
class _$ActivePositionStateCopyWithImpl<$Res>
    implements $ActivePositionStateCopyWith<$Res> {
  _$ActivePositionStateCopyWithImpl(this._self, this._then);

  final ActivePositionState _self;
  final $Res Function(ActivePositionState) _then;

  /// Create a copy of ActivePositionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? positions = null,
    Object? isShowCloseOrderConfirm = null,
    Object? message = freezed,
  }) {
    return _then(_self.copyWith(
      positions: null == positions
          ? _self.positions
          : positions // ignore: cast_nullable_to_non_nullable
              as List<PositionItemWrap>,
      isShowCloseOrderConfirm: null == isShowCloseOrderConfirm
          ? _self.isShowCloseOrderConfirm
          : isShowCloseOrderConfirm // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message?,
    ));
  }

  /// Create a copy of ActivePositionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageCopyWith<$Res>? get message {
    if (_self.message == null) {
      return null;
    }

    return $MessageCopyWith<$Res>(_self.message!, (value) {
      return _then(_self.copyWith(message: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ActivePositionState].
extension ActivePositionStatePatterns on ActivePositionState {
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
    TResult Function(_ActivePositionState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActivePositionState() when $default != null:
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
    TResult Function(_ActivePositionState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivePositionState():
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
    TResult? Function(_ActivePositionState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivePositionState() when $default != null:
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
    TResult Function(List<PositionItemWrap> positions,
            bool isShowCloseOrderConfirm, Message? message)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActivePositionState() when $default != null:
        return $default(
            _that.positions, _that.isShowCloseOrderConfirm, _that.message);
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
    TResult Function(List<PositionItemWrap> positions,
            bool isShowCloseOrderConfirm, Message? message)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivePositionState():
        return $default(
            _that.positions, _that.isShowCloseOrderConfirm, _that.message);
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
    TResult? Function(List<PositionItemWrap> positions,
            bool isShowCloseOrderConfirm, Message? message)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivePositionState() when $default != null:
        return $default(
            _that.positions, _that.isShowCloseOrderConfirm, _that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ActivePositionState implements ActivePositionState {
  const _ActivePositionState(
      {final List<PositionItemWrap> positions = const [],
      this.isShowCloseOrderConfirm = false,
      this.message})
      : _positions = positions;

  final List<PositionItemWrap> _positions;
  @override
  @JsonKey()
  List<PositionItemWrap> get positions {
    if (_positions is EqualUnmodifiableListView) return _positions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_positions);
  }

  @override
  @JsonKey()
  final bool isShowCloseOrderConfirm;
  @override
  final Message? message;

  /// Create a copy of ActivePositionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActivePositionStateCopyWith<_ActivePositionState> get copyWith =>
      __$ActivePositionStateCopyWithImpl<_ActivePositionState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ActivePositionState &&
            const DeepCollectionEquality()
                .equals(other._positions, _positions) &&
            (identical(
                    other.isShowCloseOrderConfirm, isShowCloseOrderConfirm) ||
                other.isShowCloseOrderConfirm == isShowCloseOrderConfirm) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_positions),
      isShowCloseOrderConfirm,
      message);

  @override
  String toString() {
    return 'ActivePositionState(positions: $positions, isShowCloseOrderConfirm: $isShowCloseOrderConfirm, message: $message)';
  }
}

/// @nodoc
abstract mixin class _$ActivePositionStateCopyWith<$Res>
    implements $ActivePositionStateCopyWith<$Res> {
  factory _$ActivePositionStateCopyWith(_ActivePositionState value,
          $Res Function(_ActivePositionState) _then) =
      __$ActivePositionStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<PositionItemWrap> positions,
      bool isShowCloseOrderConfirm,
      Message? message});

  @override
  $MessageCopyWith<$Res>? get message;
}

/// @nodoc
class __$ActivePositionStateCopyWithImpl<$Res>
    implements _$ActivePositionStateCopyWith<$Res> {
  __$ActivePositionStateCopyWithImpl(this._self, this._then);

  final _ActivePositionState _self;
  final $Res Function(_ActivePositionState) _then;

  /// Create a copy of ActivePositionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positions = null,
    Object? isShowCloseOrderConfirm = null,
    Object? message = freezed,
  }) {
    return _then(_ActivePositionState(
      positions: null == positions
          ? _self._positions
          : positions // ignore: cast_nullable_to_non_nullable
              as List<PositionItemWrap>,
      isShowCloseOrderConfirm: null == isShowCloseOrderConfirm
          ? _self.isShowCloseOrderConfirm
          : isShowCloseOrderConfirm // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message?,
    ));
  }

  /// Create a copy of ActivePositionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageCopyWith<$Res>? get message {
    if (_self.message == null) {
      return null;
    }

    return $MessageCopyWith<$Res>(_self.message!, (value) {
      return _then(_self.copyWith(message: value));
    });
  }
}

/// @nodoc
mixin _$PositionItemWrap {
  PositionItem get position;
  String get roi;
  String get pnl;
  String get indexPrice;
  String get im;
  String get decimal;
  String? get positionMmr;
  UserEnterPositionParams get userEnterPositionParams;
  CalculatedPositionParams get calculatedPositionParams;
  bool get isExecuting;

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PositionItemWrapCopyWith<PositionItemWrap> get copyWith =>
      _$PositionItemWrapCopyWithImpl<PositionItemWrap>(
          this as PositionItemWrap, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PositionItemWrap &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.roi, roi) || other.roi == roi) &&
            (identical(other.pnl, pnl) || other.pnl == pnl) &&
            (identical(other.indexPrice, indexPrice) ||
                other.indexPrice == indexPrice) &&
            (identical(other.im, im) || other.im == im) &&
            (identical(other.decimal, decimal) || other.decimal == decimal) &&
            (identical(other.positionMmr, positionMmr) ||
                other.positionMmr == positionMmr) &&
            (identical(
                    other.userEnterPositionParams, userEnterPositionParams) ||
                other.userEnterPositionParams == userEnterPositionParams) &&
            (identical(
                    other.calculatedPositionParams, calculatedPositionParams) ||
                other.calculatedPositionParams == calculatedPositionParams) &&
            (identical(other.isExecuting, isExecuting) ||
                other.isExecuting == isExecuting));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      position,
      roi,
      pnl,
      indexPrice,
      im,
      decimal,
      positionMmr,
      userEnterPositionParams,
      calculatedPositionParams,
      isExecuting);

  @override
  String toString() {
    return 'PositionItemWrap(position: $position, roi: $roi, pnl: $pnl, indexPrice: $indexPrice, im: $im, decimal: $decimal, positionMmr: $positionMmr, userEnterPositionParams: $userEnterPositionParams, calculatedPositionParams: $calculatedPositionParams, isExecuting: $isExecuting)';
  }
}

/// @nodoc
abstract mixin class $PositionItemWrapCopyWith<$Res> {
  factory $PositionItemWrapCopyWith(
          PositionItemWrap value, $Res Function(PositionItemWrap) _then) =
      _$PositionItemWrapCopyWithImpl;
  @useResult
  $Res call(
      {PositionItem position,
      String roi,
      String pnl,
      String indexPrice,
      String im,
      String decimal,
      String? positionMmr,
      UserEnterPositionParams userEnterPositionParams,
      CalculatedPositionParams calculatedPositionParams,
      bool isExecuting});

  $PositionItemCopyWith<$Res> get position;
  $UserEnterPositionParamsCopyWith<$Res> get userEnterPositionParams;
  $CalculatedPositionParamsCopyWith<$Res> get calculatedPositionParams;
}

/// @nodoc
class _$PositionItemWrapCopyWithImpl<$Res>
    implements $PositionItemWrapCopyWith<$Res> {
  _$PositionItemWrapCopyWithImpl(this._self, this._then);

  final PositionItemWrap _self;
  final $Res Function(PositionItemWrap) _then;

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? position = null,
    Object? roi = null,
    Object? pnl = null,
    Object? indexPrice = null,
    Object? im = null,
    Object? decimal = null,
    Object? positionMmr = freezed,
    Object? userEnterPositionParams = null,
    Object? calculatedPositionParams = null,
    Object? isExecuting = null,
  }) {
    return _then(_self.copyWith(
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as PositionItem,
      roi: null == roi
          ? _self.roi
          : roi // ignore: cast_nullable_to_non_nullable
              as String,
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as String,
      indexPrice: null == indexPrice
          ? _self.indexPrice
          : indexPrice // ignore: cast_nullable_to_non_nullable
              as String,
      im: null == im
          ? _self.im
          : im // ignore: cast_nullable_to_non_nullable
              as String,
      decimal: null == decimal
          ? _self.decimal
          : decimal // ignore: cast_nullable_to_non_nullable
              as String,
      positionMmr: freezed == positionMmr
          ? _self.positionMmr
          : positionMmr // ignore: cast_nullable_to_non_nullable
              as String?,
      userEnterPositionParams: null == userEnterPositionParams
          ? _self.userEnterPositionParams
          : userEnterPositionParams // ignore: cast_nullable_to_non_nullable
              as UserEnterPositionParams,
      calculatedPositionParams: null == calculatedPositionParams
          ? _self.calculatedPositionParams
          : calculatedPositionParams // ignore: cast_nullable_to_non_nullable
              as CalculatedPositionParams,
      isExecuting: null == isExecuting
          ? _self.isExecuting
          : isExecuting // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get position {
    return $PositionItemCopyWith<$Res>(_self.position, (value) {
      return _then(_self.copyWith(position: value));
    });
  }

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEnterPositionParamsCopyWith<$Res> get userEnterPositionParams {
    return $UserEnterPositionParamsCopyWith<$Res>(_self.userEnterPositionParams,
        (value) {
      return _then(_self.copyWith(userEnterPositionParams: value));
    });
  }

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedPositionParamsCopyWith<$Res> get calculatedPositionParams {
    return $CalculatedPositionParamsCopyWith<$Res>(
        _self.calculatedPositionParams, (value) {
      return _then(_self.copyWith(calculatedPositionParams: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PositionItemWrap].
extension PositionItemWrapPatterns on PositionItemWrap {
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
    TResult Function(_PositionItemWrap value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap() when $default != null:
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
    TResult Function(_PositionItemWrap value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap():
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
    TResult? Function(_PositionItemWrap value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap() when $default != null:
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
            PositionItem position,
            String roi,
            String pnl,
            String indexPrice,
            String im,
            String decimal,
            String? positionMmr,
            UserEnterPositionParams userEnterPositionParams,
            CalculatedPositionParams calculatedPositionParams,
            bool isExecuting)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap() when $default != null:
        return $default(
            _that.position,
            _that.roi,
            _that.pnl,
            _that.indexPrice,
            _that.im,
            _that.decimal,
            _that.positionMmr,
            _that.userEnterPositionParams,
            _that.calculatedPositionParams,
            _that.isExecuting);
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
            PositionItem position,
            String roi,
            String pnl,
            String indexPrice,
            String im,
            String decimal,
            String? positionMmr,
            UserEnterPositionParams userEnterPositionParams,
            CalculatedPositionParams calculatedPositionParams,
            bool isExecuting)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap():
        return $default(
            _that.position,
            _that.roi,
            _that.pnl,
            _that.indexPrice,
            _that.im,
            _that.decimal,
            _that.positionMmr,
            _that.userEnterPositionParams,
            _that.calculatedPositionParams,
            _that.isExecuting);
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
            PositionItem position,
            String roi,
            String pnl,
            String indexPrice,
            String im,
            String decimal,
            String? positionMmr,
            UserEnterPositionParams userEnterPositionParams,
            CalculatedPositionParams calculatedPositionParams,
            bool isExecuting)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap() when $default != null:
        return $default(
            _that.position,
            _that.roi,
            _that.pnl,
            _that.indexPrice,
            _that.im,
            _that.decimal,
            _that.positionMmr,
            _that.userEnterPositionParams,
            _that.calculatedPositionParams,
            _that.isExecuting);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PositionItemWrap implements PositionItemWrap {
  const _PositionItemWrap(
      {required this.position,
      required this.roi,
      required this.pnl,
      required this.indexPrice,
      required this.im,
      required this.decimal,
      required this.positionMmr,
      required this.userEnterPositionParams,
      required this.calculatedPositionParams,
      required this.isExecuting});

  @override
  final PositionItem position;
  @override
  final String roi;
  @override
  final String pnl;
  @override
  final String indexPrice;
  @override
  final String im;
  @override
  final String decimal;
  @override
  final String? positionMmr;
  @override
  final UserEnterPositionParams userEnterPositionParams;
  @override
  final CalculatedPositionParams calculatedPositionParams;
  @override
  final bool isExecuting;

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PositionItemWrapCopyWith<_PositionItemWrap> get copyWith =>
      __$PositionItemWrapCopyWithImpl<_PositionItemWrap>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PositionItemWrap &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.roi, roi) || other.roi == roi) &&
            (identical(other.pnl, pnl) || other.pnl == pnl) &&
            (identical(other.indexPrice, indexPrice) ||
                other.indexPrice == indexPrice) &&
            (identical(other.im, im) || other.im == im) &&
            (identical(other.decimal, decimal) || other.decimal == decimal) &&
            (identical(other.positionMmr, positionMmr) ||
                other.positionMmr == positionMmr) &&
            (identical(
                    other.userEnterPositionParams, userEnterPositionParams) ||
                other.userEnterPositionParams == userEnterPositionParams) &&
            (identical(
                    other.calculatedPositionParams, calculatedPositionParams) ||
                other.calculatedPositionParams == calculatedPositionParams) &&
            (identical(other.isExecuting, isExecuting) ||
                other.isExecuting == isExecuting));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      position,
      roi,
      pnl,
      indexPrice,
      im,
      decimal,
      positionMmr,
      userEnterPositionParams,
      calculatedPositionParams,
      isExecuting);

  @override
  String toString() {
    return 'PositionItemWrap(position: $position, roi: $roi, pnl: $pnl, indexPrice: $indexPrice, im: $im, decimal: $decimal, positionMmr: $positionMmr, userEnterPositionParams: $userEnterPositionParams, calculatedPositionParams: $calculatedPositionParams, isExecuting: $isExecuting)';
  }
}

/// @nodoc
abstract mixin class _$PositionItemWrapCopyWith<$Res>
    implements $PositionItemWrapCopyWith<$Res> {
  factory _$PositionItemWrapCopyWith(
          _PositionItemWrap value, $Res Function(_PositionItemWrap) _then) =
      __$PositionItemWrapCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PositionItem position,
      String roi,
      String pnl,
      String indexPrice,
      String im,
      String decimal,
      String? positionMmr,
      UserEnterPositionParams userEnterPositionParams,
      CalculatedPositionParams calculatedPositionParams,
      bool isExecuting});

  @override
  $PositionItemCopyWith<$Res> get position;
  @override
  $UserEnterPositionParamsCopyWith<$Res> get userEnterPositionParams;
  @override
  $CalculatedPositionParamsCopyWith<$Res> get calculatedPositionParams;
}

/// @nodoc
class __$PositionItemWrapCopyWithImpl<$Res>
    implements _$PositionItemWrapCopyWith<$Res> {
  __$PositionItemWrapCopyWithImpl(this._self, this._then);

  final _PositionItemWrap _self;
  final $Res Function(_PositionItemWrap) _then;

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? position = null,
    Object? roi = null,
    Object? pnl = null,
    Object? indexPrice = null,
    Object? im = null,
    Object? decimal = null,
    Object? positionMmr = freezed,
    Object? userEnterPositionParams = null,
    Object? calculatedPositionParams = null,
    Object? isExecuting = null,
  }) {
    return _then(_PositionItemWrap(
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as PositionItem,
      roi: null == roi
          ? _self.roi
          : roi // ignore: cast_nullable_to_non_nullable
              as String,
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as String,
      indexPrice: null == indexPrice
          ? _self.indexPrice
          : indexPrice // ignore: cast_nullable_to_non_nullable
              as String,
      im: null == im
          ? _self.im
          : im // ignore: cast_nullable_to_non_nullable
              as String,
      decimal: null == decimal
          ? _self.decimal
          : decimal // ignore: cast_nullable_to_non_nullable
              as String,
      positionMmr: freezed == positionMmr
          ? _self.positionMmr
          : positionMmr // ignore: cast_nullable_to_non_nullable
              as String?,
      userEnterPositionParams: null == userEnterPositionParams
          ? _self.userEnterPositionParams
          : userEnterPositionParams // ignore: cast_nullable_to_non_nullable
              as UserEnterPositionParams,
      calculatedPositionParams: null == calculatedPositionParams
          ? _self.calculatedPositionParams
          : calculatedPositionParams // ignore: cast_nullable_to_non_nullable
              as CalculatedPositionParams,
      isExecuting: null == isExecuting
          ? _self.isExecuting
          : isExecuting // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get position {
    return $PositionItemCopyWith<$Res>(_self.position, (value) {
      return _then(_self.copyWith(position: value));
    });
  }

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEnterPositionParamsCopyWith<$Res> get userEnterPositionParams {
    return $UserEnterPositionParamsCopyWith<$Res>(_self.userEnterPositionParams,
        (value) {
      return _then(_self.copyWith(userEnterPositionParams: value));
    });
  }

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedPositionParamsCopyWith<$Res> get calculatedPositionParams {
    return $CalculatedPositionParamsCopyWith<$Res>(
        _self.calculatedPositionParams, (value) {
      return _then(_self.copyWith(calculatedPositionParams: value));
    });
  }
}

/// @nodoc
mixin _$UserEnterPositionParams {
  int get leverage;
  TpSlType get tpslType;
  String get takeProfit;
  String get stopLoss;
  String get addCollateral;
  String get removeCollateral;
  String get targetPositionSize;

  /// Create a copy of UserEnterPositionParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserEnterPositionParamsCopyWith<UserEnterPositionParams> get copyWith =>
      _$UserEnterPositionParamsCopyWithImpl<UserEnterPositionParams>(
          this as UserEnterPositionParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserEnterPositionParams &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.tpslType, tpslType) ||
                other.tpslType == tpslType) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss) &&
            (identical(other.addCollateral, addCollateral) ||
                other.addCollateral == addCollateral) &&
            (identical(other.removeCollateral, removeCollateral) ||
                other.removeCollateral == removeCollateral) &&
            (identical(other.targetPositionSize, targetPositionSize) ||
                other.targetPositionSize == targetPositionSize));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leverage, tpslType, takeProfit,
      stopLoss, addCollateral, removeCollateral, targetPositionSize);

  @override
  String toString() {
    return 'UserEnterPositionParams(leverage: $leverage, tpslType: $tpslType, takeProfit: $takeProfit, stopLoss: $stopLoss, addCollateral: $addCollateral, removeCollateral: $removeCollateral, targetPositionSize: $targetPositionSize)';
  }
}

/// @nodoc
abstract mixin class $UserEnterPositionParamsCopyWith<$Res> {
  factory $UserEnterPositionParamsCopyWith(UserEnterPositionParams value,
          $Res Function(UserEnterPositionParams) _then) =
      _$UserEnterPositionParamsCopyWithImpl;
  @useResult
  $Res call(
      {int leverage,
      TpSlType tpslType,
      String takeProfit,
      String stopLoss,
      String addCollateral,
      String removeCollateral,
      String targetPositionSize});
}

/// @nodoc
class _$UserEnterPositionParamsCopyWithImpl<$Res>
    implements $UserEnterPositionParamsCopyWith<$Res> {
  _$UserEnterPositionParamsCopyWithImpl(this._self, this._then);

  final UserEnterPositionParams _self;
  final $Res Function(UserEnterPositionParams) _then;

  /// Create a copy of UserEnterPositionParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leverage = null,
    Object? tpslType = null,
    Object? takeProfit = null,
    Object? stopLoss = null,
    Object? addCollateral = null,
    Object? removeCollateral = null,
    Object? targetPositionSize = null,
  }) {
    return _then(_self.copyWith(
      leverage: null == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as int,
      tpslType: null == tpslType
          ? _self.tpslType
          : tpslType // ignore: cast_nullable_to_non_nullable
              as TpSlType,
      takeProfit: null == takeProfit
          ? _self.takeProfit
          : takeProfit // ignore: cast_nullable_to_non_nullable
              as String,
      stopLoss: null == stopLoss
          ? _self.stopLoss
          : stopLoss // ignore: cast_nullable_to_non_nullable
              as String,
      addCollateral: null == addCollateral
          ? _self.addCollateral
          : addCollateral // ignore: cast_nullable_to_non_nullable
              as String,
      removeCollateral: null == removeCollateral
          ? _self.removeCollateral
          : removeCollateral // ignore: cast_nullable_to_non_nullable
              as String,
      targetPositionSize: null == targetPositionSize
          ? _self.targetPositionSize
          : targetPositionSize // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserEnterPositionParams].
extension UserEnterPositionParamsPatterns on UserEnterPositionParams {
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
    TResult Function(_UserEnterPositionParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams() when $default != null:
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
    TResult Function(_UserEnterPositionParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams():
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
    TResult? Function(_UserEnterPositionParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams() when $default != null:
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
            int leverage,
            TpSlType tpslType,
            String takeProfit,
            String stopLoss,
            String addCollateral,
            String removeCollateral,
            String targetPositionSize)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams() when $default != null:
        return $default(
            _that.leverage,
            _that.tpslType,
            _that.takeProfit,
            _that.stopLoss,
            _that.addCollateral,
            _that.removeCollateral,
            _that.targetPositionSize);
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
            int leverage,
            TpSlType tpslType,
            String takeProfit,
            String stopLoss,
            String addCollateral,
            String removeCollateral,
            String targetPositionSize)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams():
        return $default(
            _that.leverage,
            _that.tpslType,
            _that.takeProfit,
            _that.stopLoss,
            _that.addCollateral,
            _that.removeCollateral,
            _that.targetPositionSize);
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
            int leverage,
            TpSlType tpslType,
            String takeProfit,
            String stopLoss,
            String addCollateral,
            String removeCollateral,
            String targetPositionSize)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams() when $default != null:
        return $default(
            _that.leverage,
            _that.tpslType,
            _that.takeProfit,
            _that.stopLoss,
            _that.addCollateral,
            _that.removeCollateral,
            _that.targetPositionSize);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UserEnterPositionParams implements UserEnterPositionParams {
  const _UserEnterPositionParams(
      {required this.leverage,
      required this.tpslType,
      required this.takeProfit,
      required this.stopLoss,
      required this.addCollateral,
      required this.removeCollateral,
      required this.targetPositionSize});

  @override
  final int leverage;
  @override
  final TpSlType tpslType;
  @override
  final String takeProfit;
  @override
  final String stopLoss;
  @override
  final String addCollateral;
  @override
  final String removeCollateral;
  @override
  final String targetPositionSize;

  /// Create a copy of UserEnterPositionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserEnterPositionParamsCopyWith<_UserEnterPositionParams> get copyWith =>
      __$UserEnterPositionParamsCopyWithImpl<_UserEnterPositionParams>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserEnterPositionParams &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.tpslType, tpslType) ||
                other.tpslType == tpslType) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss) &&
            (identical(other.addCollateral, addCollateral) ||
                other.addCollateral == addCollateral) &&
            (identical(other.removeCollateral, removeCollateral) ||
                other.removeCollateral == removeCollateral) &&
            (identical(other.targetPositionSize, targetPositionSize) ||
                other.targetPositionSize == targetPositionSize));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leverage, tpslType, takeProfit,
      stopLoss, addCollateral, removeCollateral, targetPositionSize);

  @override
  String toString() {
    return 'UserEnterPositionParams(leverage: $leverage, tpslType: $tpslType, takeProfit: $takeProfit, stopLoss: $stopLoss, addCollateral: $addCollateral, removeCollateral: $removeCollateral, targetPositionSize: $targetPositionSize)';
  }
}

/// @nodoc
abstract mixin class _$UserEnterPositionParamsCopyWith<$Res>
    implements $UserEnterPositionParamsCopyWith<$Res> {
  factory _$UserEnterPositionParamsCopyWith(_UserEnterPositionParams value,
          $Res Function(_UserEnterPositionParams) _then) =
      __$UserEnterPositionParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int leverage,
      TpSlType tpslType,
      String takeProfit,
      String stopLoss,
      String addCollateral,
      String removeCollateral,
      String targetPositionSize});
}

/// @nodoc
class __$UserEnterPositionParamsCopyWithImpl<$Res>
    implements _$UserEnterPositionParamsCopyWith<$Res> {
  __$UserEnterPositionParamsCopyWithImpl(this._self, this._then);

  final _UserEnterPositionParams _self;
  final $Res Function(_UserEnterPositionParams) _then;

  /// Create a copy of UserEnterPositionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? leverage = null,
    Object? tpslType = null,
    Object? takeProfit = null,
    Object? stopLoss = null,
    Object? addCollateral = null,
    Object? removeCollateral = null,
    Object? targetPositionSize = null,
  }) {
    return _then(_UserEnterPositionParams(
      leverage: null == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as int,
      tpslType: null == tpslType
          ? _self.tpslType
          : tpslType // ignore: cast_nullable_to_non_nullable
              as TpSlType,
      takeProfit: null == takeProfit
          ? _self.takeProfit
          : takeProfit // ignore: cast_nullable_to_non_nullable
              as String,
      stopLoss: null == stopLoss
          ? _self.stopLoss
          : stopLoss // ignore: cast_nullable_to_non_nullable
              as String,
      addCollateral: null == addCollateral
          ? _self.addCollateral
          : addCollateral // ignore: cast_nullable_to_non_nullable
              as String,
      removeCollateral: null == removeCollateral
          ? _self.removeCollateral
          : removeCollateral // ignore: cast_nullable_to_non_nullable
              as String,
      targetPositionSize: null == targetPositionSize
          ? _self.targetPositionSize
          : targetPositionSize // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$CalculatedPositionParams {
  String? get tpPnl;
  String? get slPnl;
  String? get tpPrice;
  String? get slPrice;
  String? get newCollateral;
  String? get newLeverage;

  /// Create a copy of CalculatedPositionParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CalculatedPositionParamsCopyWith<CalculatedPositionParams> get copyWith =>
      _$CalculatedPositionParamsCopyWithImpl<CalculatedPositionParams>(
          this as CalculatedPositionParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CalculatedPositionParams &&
            (identical(other.tpPnl, tpPnl) || other.tpPnl == tpPnl) &&
            (identical(other.slPnl, slPnl) || other.slPnl == slPnl) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.newCollateral, newCollateral) ||
                other.newCollateral == newCollateral) &&
            (identical(other.newLeverage, newLeverage) ||
                other.newLeverage == newLeverage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, tpPnl, slPnl, tpPrice, slPrice, newCollateral, newLeverage);

  @override
  String toString() {
    return 'CalculatedPositionParams(tpPnl: $tpPnl, slPnl: $slPnl, tpPrice: $tpPrice, slPrice: $slPrice, newCollateral: $newCollateral, newLeverage: $newLeverage)';
  }
}

/// @nodoc
abstract mixin class $CalculatedPositionParamsCopyWith<$Res> {
  factory $CalculatedPositionParamsCopyWith(CalculatedPositionParams value,
          $Res Function(CalculatedPositionParams) _then) =
      _$CalculatedPositionParamsCopyWithImpl;
  @useResult
  $Res call(
      {String? tpPnl,
      String? slPnl,
      String? tpPrice,
      String? slPrice,
      String? newCollateral,
      String? newLeverage});
}

/// @nodoc
class _$CalculatedPositionParamsCopyWithImpl<$Res>
    implements $CalculatedPositionParamsCopyWith<$Res> {
  _$CalculatedPositionParamsCopyWithImpl(this._self, this._then);

  final CalculatedPositionParams _self;
  final $Res Function(CalculatedPositionParams) _then;

  /// Create a copy of CalculatedPositionParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tpPnl = freezed,
    Object? slPnl = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? newCollateral = freezed,
    Object? newLeverage = freezed,
  }) {
    return _then(_self.copyWith(
      tpPnl: freezed == tpPnl
          ? _self.tpPnl
          : tpPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      slPnl: freezed == slPnl
          ? _self.slPnl
          : slPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      newCollateral: freezed == newCollateral
          ? _self.newCollateral
          : newCollateral // ignore: cast_nullable_to_non_nullable
              as String?,
      newLeverage: freezed == newLeverage
          ? _self.newLeverage
          : newLeverage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CalculatedPositionParams].
extension CalculatedPositionParamsPatterns on CalculatedPositionParams {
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
    TResult Function(_CalculatedPositionParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedPositionParams() when $default != null:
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
    TResult Function(_CalculatedPositionParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedPositionParams():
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
    TResult? Function(_CalculatedPositionParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedPositionParams() when $default != null:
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
    TResult Function(String? tpPnl, String? slPnl, String? tpPrice,
            String? slPrice, String? newCollateral, String? newLeverage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedPositionParams() when $default != null:
        return $default(_that.tpPnl, _that.slPnl, _that.tpPrice, _that.slPrice,
            _that.newCollateral, _that.newLeverage);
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
    TResult Function(String? tpPnl, String? slPnl, String? tpPrice,
            String? slPrice, String? newCollateral, String? newLeverage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedPositionParams():
        return $default(_that.tpPnl, _that.slPnl, _that.tpPrice, _that.slPrice,
            _that.newCollateral, _that.newLeverage);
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
    TResult? Function(String? tpPnl, String? slPnl, String? tpPrice,
            String? slPrice, String? newCollateral, String? newLeverage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedPositionParams() when $default != null:
        return $default(_that.tpPnl, _that.slPnl, _that.tpPrice, _that.slPrice,
            _that.newCollateral, _that.newLeverage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CalculatedPositionParams extends CalculatedPositionParams {
  const _CalculatedPositionParams(
      {required this.tpPnl,
      required this.slPnl,
      required this.tpPrice,
      required this.slPrice,
      required this.newCollateral,
      required this.newLeverage})
      : super._();

  @override
  final String? tpPnl;
  @override
  final String? slPnl;
  @override
  final String? tpPrice;
  @override
  final String? slPrice;
  @override
  final String? newCollateral;
  @override
  final String? newLeverage;

  /// Create a copy of CalculatedPositionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CalculatedPositionParamsCopyWith<_CalculatedPositionParams> get copyWith =>
      __$CalculatedPositionParamsCopyWithImpl<_CalculatedPositionParams>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CalculatedPositionParams &&
            (identical(other.tpPnl, tpPnl) || other.tpPnl == tpPnl) &&
            (identical(other.slPnl, slPnl) || other.slPnl == slPnl) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.newCollateral, newCollateral) ||
                other.newCollateral == newCollateral) &&
            (identical(other.newLeverage, newLeverage) ||
                other.newLeverage == newLeverage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, tpPnl, slPnl, tpPrice, slPrice, newCollateral, newLeverage);

  @override
  String toString() {
    return 'CalculatedPositionParams(tpPnl: $tpPnl, slPnl: $slPnl, tpPrice: $tpPrice, slPrice: $slPrice, newCollateral: $newCollateral, newLeverage: $newLeverage)';
  }
}

/// @nodoc
abstract mixin class _$CalculatedPositionParamsCopyWith<$Res>
    implements $CalculatedPositionParamsCopyWith<$Res> {
  factory _$CalculatedPositionParamsCopyWith(_CalculatedPositionParams value,
          $Res Function(_CalculatedPositionParams) _then) =
      __$CalculatedPositionParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? tpPnl,
      String? slPnl,
      String? tpPrice,
      String? slPrice,
      String? newCollateral,
      String? newLeverage});
}

/// @nodoc
class __$CalculatedPositionParamsCopyWithImpl<$Res>
    implements _$CalculatedPositionParamsCopyWith<$Res> {
  __$CalculatedPositionParamsCopyWithImpl(this._self, this._then);

  final _CalculatedPositionParams _self;
  final $Res Function(_CalculatedPositionParams) _then;

  /// Create a copy of CalculatedPositionParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tpPnl = freezed,
    Object? slPnl = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? newCollateral = freezed,
    Object? newLeverage = freezed,
  }) {
    return _then(_CalculatedPositionParams(
      tpPnl: freezed == tpPnl
          ? _self.tpPnl
          : tpPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      slPnl: freezed == slPnl
          ? _self.slPnl
          : slPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      newCollateral: freezed == newCollateral
          ? _self.newCollateral
          : newCollateral // ignore: cast_nullable_to_non_nullable
              as String?,
      newLeverage: freezed == newLeverage
          ? _self.newLeverage
          : newLeverage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
