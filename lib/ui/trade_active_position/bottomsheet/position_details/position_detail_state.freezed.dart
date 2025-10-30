// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'position_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PositionDetailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PositionDetailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PositionDetailState()';
  }
}

/// @nodoc
class $PositionDetailStateCopyWith<$Res> {
  $PositionDetailStateCopyWith(
      PositionDetailState _, $Res Function(PositionDetailState) __);
}

/// Adds pattern-matching-related methods to [PositionDetailState].
extension PositionDetailStatePatterns on PositionDetailState {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loaded value)? loaded,
    TResult Function(LoadedFailure value)? loadedFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case Loaded() when loaded != null:
        return loaded(_that);
      case LoadedFailure() when loadedFailure != null:
        return loadedFailure(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loaded value) loaded,
    required TResult Function(LoadedFailure value) loadedFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case Loaded():
        return loaded(_that);
      case LoadedFailure():
        return loadedFailure(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(LoadedFailure value)? loadedFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case Loaded() when loaded != null:
        return loaded(_that);
      case LoadedFailure() when loadedFailure != null:
        return loadedFailure(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(
            UiNeedShowParams uiNeedShowParams,
            UserEnterPositionParams userEnterPositionParams,
            CalculatedPositionParams calculatedPositionParams,
            Message? message)?
        loaded,
    TResult Function(String error, String positionId)? loadedFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Loaded() when loaded != null:
        return loaded(_that.uiNeedShowParams, _that.userEnterPositionParams,
            _that.calculatedPositionParams, _that.message);
      case LoadedFailure() when loadedFailure != null:
        return loadedFailure(_that.error, _that.positionId);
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
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            UiNeedShowParams uiNeedShowParams,
            UserEnterPositionParams userEnterPositionParams,
            CalculatedPositionParams calculatedPositionParams,
            Message? message)
        loaded,
    required TResult Function(String error, String positionId) loadedFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case Loaded():
        return loaded(_that.uiNeedShowParams, _that.userEnterPositionParams,
            _that.calculatedPositionParams, _that.message);
      case LoadedFailure():
        return loadedFailure(_that.error, _that.positionId);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(
            UiNeedShowParams uiNeedShowParams,
            UserEnterPositionParams userEnterPositionParams,
            CalculatedPositionParams calculatedPositionParams,
            Message? message)?
        loaded,
    TResult? Function(String error, String positionId)? loadedFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Loaded() when loaded != null:
        return loaded(_that.uiNeedShowParams, _that.userEnterPositionParams,
            _that.calculatedPositionParams, _that.message);
      case LoadedFailure() when loadedFailure != null:
        return loadedFailure(_that.error, _that.positionId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements PositionDetailState {
  const Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PositionDetailState.initial()';
  }
}

/// @nodoc

class Loaded implements PositionDetailState {
  const Loaded(
      {required this.uiNeedShowParams,
      required this.userEnterPositionParams,
      required this.calculatedPositionParams,
      this.message});

  final UiNeedShowParams uiNeedShowParams;
  final UserEnterPositionParams userEnterPositionParams;
  final CalculatedPositionParams calculatedPositionParams;
  final Message? message;

  /// Create a copy of PositionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadedCopyWith<Loaded> get copyWith =>
      _$LoadedCopyWithImpl<Loaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Loaded &&
            (identical(other.uiNeedShowParams, uiNeedShowParams) ||
                other.uiNeedShowParams == uiNeedShowParams) &&
            (identical(
                    other.userEnterPositionParams, userEnterPositionParams) ||
                other.userEnterPositionParams == userEnterPositionParams) &&
            (identical(
                    other.calculatedPositionParams, calculatedPositionParams) ||
                other.calculatedPositionParams == calculatedPositionParams) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uiNeedShowParams,
      userEnterPositionParams, calculatedPositionParams, message);

  @override
  String toString() {
    return 'PositionDetailState.loaded(uiNeedShowParams: $uiNeedShowParams, userEnterPositionParams: $userEnterPositionParams, calculatedPositionParams: $calculatedPositionParams, message: $message)';
  }
}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res>
    implements $PositionDetailStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) =
      _$LoadedCopyWithImpl;
  @useResult
  $Res call(
      {UiNeedShowParams uiNeedShowParams,
      UserEnterPositionParams userEnterPositionParams,
      CalculatedPositionParams calculatedPositionParams,
      Message? message});

  $UiNeedShowParamsCopyWith<$Res> get uiNeedShowParams;
  $UserEnterPositionParamsCopyWith<$Res> get userEnterPositionParams;
  $CalculatedPositionParamsCopyWith<$Res> get calculatedPositionParams;
  $MessageCopyWith<$Res>? get message;
}

/// @nodoc
class _$LoadedCopyWithImpl<$Res> implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

  /// Create a copy of PositionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? uiNeedShowParams = null,
    Object? userEnterPositionParams = null,
    Object? calculatedPositionParams = null,
    Object? message = freezed,
  }) {
    return _then(Loaded(
      uiNeedShowParams: null == uiNeedShowParams
          ? _self.uiNeedShowParams
          : uiNeedShowParams // ignore: cast_nullable_to_non_nullable
              as UiNeedShowParams,
      userEnterPositionParams: null == userEnterPositionParams
          ? _self.userEnterPositionParams
          : userEnterPositionParams // ignore: cast_nullable_to_non_nullable
              as UserEnterPositionParams,
      calculatedPositionParams: null == calculatedPositionParams
          ? _self.calculatedPositionParams
          : calculatedPositionParams // ignore: cast_nullable_to_non_nullable
              as CalculatedPositionParams,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message?,
    ));
  }

  /// Create a copy of PositionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UiNeedShowParamsCopyWith<$Res> get uiNeedShowParams {
    return $UiNeedShowParamsCopyWith<$Res>(_self.uiNeedShowParams, (value) {
      return _then(_self.copyWith(uiNeedShowParams: value));
    });
  }

  /// Create a copy of PositionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEnterPositionParamsCopyWith<$Res> get userEnterPositionParams {
    return $UserEnterPositionParamsCopyWith<$Res>(_self.userEnterPositionParams,
        (value) {
      return _then(_self.copyWith(userEnterPositionParams: value));
    });
  }

  /// Create a copy of PositionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedPositionParamsCopyWith<$Res> get calculatedPositionParams {
    return $CalculatedPositionParamsCopyWith<$Res>(
        _self.calculatedPositionParams, (value) {
      return _then(_self.copyWith(calculatedPositionParams: value));
    });
  }

  /// Create a copy of PositionDetailState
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

class LoadedFailure implements PositionDetailState {
  const LoadedFailure({required this.error, required this.positionId});

  final String error;
  final String positionId;

  /// Create a copy of PositionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadedFailureCopyWith<LoadedFailure> get copyWith =>
      _$LoadedFailureCopyWithImpl<LoadedFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadedFailure &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, positionId);

  @override
  String toString() {
    return 'PositionDetailState.loadedFailure(error: $error, positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $LoadedFailureCopyWith<$Res>
    implements $PositionDetailStateCopyWith<$Res> {
  factory $LoadedFailureCopyWith(
          LoadedFailure value, $Res Function(LoadedFailure) _then) =
      _$LoadedFailureCopyWithImpl;
  @useResult
  $Res call({String error, String positionId});
}

/// @nodoc
class _$LoadedFailureCopyWithImpl<$Res>
    implements $LoadedFailureCopyWith<$Res> {
  _$LoadedFailureCopyWithImpl(this._self, this._then);

  final LoadedFailure _self;
  final $Res Function(LoadedFailure) _then;

  /// Create a copy of PositionDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
    Object? positionId = null,
  }) {
    return _then(LoadedFailure(
      error: null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
      positionId: null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$UiNeedShowParams {
  String get indexPrice;
  PositionItem get positionItem;
  String get fundingFee;
  String get pnl;
  String get roi;
  bool get isHolding;
  bool get isShowOrderConfirm;

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UiNeedShowParamsCopyWith<UiNeedShowParams> get copyWith =>
      _$UiNeedShowParamsCopyWithImpl<UiNeedShowParams>(
          this as UiNeedShowParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UiNeedShowParams &&
            (identical(other.indexPrice, indexPrice) ||
                other.indexPrice == indexPrice) &&
            (identical(other.positionItem, positionItem) ||
                other.positionItem == positionItem) &&
            (identical(other.fundingFee, fundingFee) ||
                other.fundingFee == fundingFee) &&
            (identical(other.pnl, pnl) || other.pnl == pnl) &&
            (identical(other.roi, roi) || other.roi == roi) &&
            (identical(other.isHolding, isHolding) ||
                other.isHolding == isHolding) &&
            (identical(other.isShowOrderConfirm, isShowOrderConfirm) ||
                other.isShowOrderConfirm == isShowOrderConfirm));
  }

  @override
  int get hashCode => Object.hash(runtimeType, indexPrice, positionItem,
      fundingFee, pnl, roi, isHolding, isShowOrderConfirm);

  @override
  String toString() {
    return 'UiNeedShowParams(indexPrice: $indexPrice, positionItem: $positionItem, fundingFee: $fundingFee, pnl: $pnl, roi: $roi, isHolding: $isHolding, isShowOrderConfirm: $isShowOrderConfirm)';
  }
}

/// @nodoc
abstract mixin class $UiNeedShowParamsCopyWith<$Res> {
  factory $UiNeedShowParamsCopyWith(
          UiNeedShowParams value, $Res Function(UiNeedShowParams) _then) =
      _$UiNeedShowParamsCopyWithImpl;
  @useResult
  $Res call(
      {String indexPrice,
      PositionItem positionItem,
      String fundingFee,
      String pnl,
      String roi,
      bool isHolding,
      bool isShowOrderConfirm});

  $PositionItemCopyWith<$Res> get positionItem;
}

/// @nodoc
class _$UiNeedShowParamsCopyWithImpl<$Res>
    implements $UiNeedShowParamsCopyWith<$Res> {
  _$UiNeedShowParamsCopyWithImpl(this._self, this._then);

  final UiNeedShowParams _self;
  final $Res Function(UiNeedShowParams) _then;

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? indexPrice = null,
    Object? positionItem = null,
    Object? fundingFee = null,
    Object? pnl = null,
    Object? roi = null,
    Object? isHolding = null,
    Object? isShowOrderConfirm = null,
  }) {
    return _then(_self.copyWith(
      indexPrice: null == indexPrice
          ? _self.indexPrice
          : indexPrice // ignore: cast_nullable_to_non_nullable
              as String,
      positionItem: null == positionItem
          ? _self.positionItem
          : positionItem // ignore: cast_nullable_to_non_nullable
              as PositionItem,
      fundingFee: null == fundingFee
          ? _self.fundingFee
          : fundingFee // ignore: cast_nullable_to_non_nullable
              as String,
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as String,
      roi: null == roi
          ? _self.roi
          : roi // ignore: cast_nullable_to_non_nullable
              as String,
      isHolding: null == isHolding
          ? _self.isHolding
          : isHolding // ignore: cast_nullable_to_non_nullable
              as bool,
      isShowOrderConfirm: null == isShowOrderConfirm
          ? _self.isShowOrderConfirm
          : isShowOrderConfirm // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get positionItem {
    return $PositionItemCopyWith<$Res>(_self.positionItem, (value) {
      return _then(_self.copyWith(positionItem: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UiNeedShowParams].
extension UiNeedShowParamsPatterns on UiNeedShowParams {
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
    TResult Function(_UiNeedShowParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams() when $default != null:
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
    TResult Function(_UiNeedShowParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams():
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
    TResult? Function(_UiNeedShowParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams() when $default != null:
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
            String indexPrice,
            PositionItem positionItem,
            String fundingFee,
            String pnl,
            String roi,
            bool isHolding,
            bool isShowOrderConfirm)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams() when $default != null:
        return $default(_that.indexPrice, _that.positionItem, _that.fundingFee,
            _that.pnl, _that.roi, _that.isHolding, _that.isShowOrderConfirm);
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
            String indexPrice,
            PositionItem positionItem,
            String fundingFee,
            String pnl,
            String roi,
            bool isHolding,
            bool isShowOrderConfirm)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams():
        return $default(_that.indexPrice, _that.positionItem, _that.fundingFee,
            _that.pnl, _that.roi, _that.isHolding, _that.isShowOrderConfirm);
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
            String indexPrice,
            PositionItem positionItem,
            String fundingFee,
            String pnl,
            String roi,
            bool isHolding,
            bool isShowOrderConfirm)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams() when $default != null:
        return $default(_that.indexPrice, _that.positionItem, _that.fundingFee,
            _that.pnl, _that.roi, _that.isHolding, _that.isShowOrderConfirm);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UiNeedShowParams implements UiNeedShowParams {
  const _UiNeedShowParams(
      {required this.indexPrice,
      required this.positionItem,
      required this.fundingFee,
      required this.pnl,
      required this.roi,
      required this.isHolding,
      required this.isShowOrderConfirm});

  @override
  final String indexPrice;
  @override
  final PositionItem positionItem;
  @override
  final String fundingFee;
  @override
  final String pnl;
  @override
  final String roi;
  @override
  final bool isHolding;
  @override
  final bool isShowOrderConfirm;

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UiNeedShowParamsCopyWith<_UiNeedShowParams> get copyWith =>
      __$UiNeedShowParamsCopyWithImpl<_UiNeedShowParams>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UiNeedShowParams &&
            (identical(other.indexPrice, indexPrice) ||
                other.indexPrice == indexPrice) &&
            (identical(other.positionItem, positionItem) ||
                other.positionItem == positionItem) &&
            (identical(other.fundingFee, fundingFee) ||
                other.fundingFee == fundingFee) &&
            (identical(other.pnl, pnl) || other.pnl == pnl) &&
            (identical(other.roi, roi) || other.roi == roi) &&
            (identical(other.isHolding, isHolding) ||
                other.isHolding == isHolding) &&
            (identical(other.isShowOrderConfirm, isShowOrderConfirm) ||
                other.isShowOrderConfirm == isShowOrderConfirm));
  }

  @override
  int get hashCode => Object.hash(runtimeType, indexPrice, positionItem,
      fundingFee, pnl, roi, isHolding, isShowOrderConfirm);

  @override
  String toString() {
    return 'UiNeedShowParams(indexPrice: $indexPrice, positionItem: $positionItem, fundingFee: $fundingFee, pnl: $pnl, roi: $roi, isHolding: $isHolding, isShowOrderConfirm: $isShowOrderConfirm)';
  }
}

/// @nodoc
abstract mixin class _$UiNeedShowParamsCopyWith<$Res>
    implements $UiNeedShowParamsCopyWith<$Res> {
  factory _$UiNeedShowParamsCopyWith(
          _UiNeedShowParams value, $Res Function(_UiNeedShowParams) _then) =
      __$UiNeedShowParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String indexPrice,
      PositionItem positionItem,
      String fundingFee,
      String pnl,
      String roi,
      bool isHolding,
      bool isShowOrderConfirm});

  @override
  $PositionItemCopyWith<$Res> get positionItem;
}

/// @nodoc
class __$UiNeedShowParamsCopyWithImpl<$Res>
    implements _$UiNeedShowParamsCopyWith<$Res> {
  __$UiNeedShowParamsCopyWithImpl(this._self, this._then);

  final _UiNeedShowParams _self;
  final $Res Function(_UiNeedShowParams) _then;

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? indexPrice = null,
    Object? positionItem = null,
    Object? fundingFee = null,
    Object? pnl = null,
    Object? roi = null,
    Object? isHolding = null,
    Object? isShowOrderConfirm = null,
  }) {
    return _then(_UiNeedShowParams(
      indexPrice: null == indexPrice
          ? _self.indexPrice
          : indexPrice // ignore: cast_nullable_to_non_nullable
              as String,
      positionItem: null == positionItem
          ? _self.positionItem
          : positionItem // ignore: cast_nullable_to_non_nullable
              as PositionItem,
      fundingFee: null == fundingFee
          ? _self.fundingFee
          : fundingFee // ignore: cast_nullable_to_non_nullable
              as String,
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as String,
      roi: null == roi
          ? _self.roi
          : roi // ignore: cast_nullable_to_non_nullable
              as String,
      isHolding: null == isHolding
          ? _self.isHolding
          : isHolding // ignore: cast_nullable_to_non_nullable
              as bool,
      isShowOrderConfirm: null == isShowOrderConfirm
          ? _self.isShowOrderConfirm
          : isShowOrderConfirm // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get positionItem {
    return $PositionItemCopyWith<$Res>(_self.positionItem, (value) {
      return _then(_self.copyWith(positionItem: value));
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
                other.removeCollateral == removeCollateral));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leverage, tpslType, takeProfit,
      stopLoss, addCollateral, removeCollateral);

  @override
  String toString() {
    return 'UserEnterPositionParams(leverage: $leverage, tpslType: $tpslType, takeProfit: $takeProfit, stopLoss: $stopLoss, addCollateral: $addCollateral, removeCollateral: $removeCollateral)';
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
      String removeCollateral});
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
    TResult Function(int leverage, TpSlType tpslType, String takeProfit,
            String stopLoss, String addCollateral, String removeCollateral)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams() when $default != null:
        return $default(_that.leverage, _that.tpslType, _that.takeProfit,
            _that.stopLoss, _that.addCollateral, _that.removeCollateral);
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
    TResult Function(int leverage, TpSlType tpslType, String takeProfit,
            String stopLoss, String addCollateral, String removeCollateral)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams():
        return $default(_that.leverage, _that.tpslType, _that.takeProfit,
            _that.stopLoss, _that.addCollateral, _that.removeCollateral);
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
    TResult? Function(int leverage, TpSlType tpslType, String takeProfit,
            String stopLoss, String addCollateral, String removeCollateral)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterPositionParams() when $default != null:
        return $default(_that.leverage, _that.tpslType, _that.takeProfit,
            _that.stopLoss, _that.addCollateral, _that.removeCollateral);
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
      required this.removeCollateral});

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
                other.removeCollateral == removeCollateral));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leverage, tpslType, takeProfit,
      stopLoss, addCollateral, removeCollateral);

  @override
  String toString() {
    return 'UserEnterPositionParams(leverage: $leverage, tpslType: $tpslType, takeProfit: $takeProfit, stopLoss: $stopLoss, addCollateral: $addCollateral, removeCollateral: $removeCollateral)';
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
      String removeCollateral});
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
