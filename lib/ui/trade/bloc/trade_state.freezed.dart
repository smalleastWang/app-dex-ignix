// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trade_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TradeState {
  UiNeedShowParams? get uiNeedShowParams;
  UserEnterOrderParams? get userEnterOrderParams;
  CalculatedOrderParams? get calculatedOrderParams;
  Message? get message;
  bool get isExecuting;

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TradeStateCopyWith<TradeState> get copyWith =>
      _$TradeStateCopyWithImpl<TradeState>(this as TradeState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TradeState &&
            (identical(other.uiNeedShowParams, uiNeedShowParams) ||
                other.uiNeedShowParams == uiNeedShowParams) &&
            (identical(other.userEnterOrderParams, userEnterOrderParams) ||
                other.userEnterOrderParams == userEnterOrderParams) &&
            (identical(other.calculatedOrderParams, calculatedOrderParams) ||
                other.calculatedOrderParams == calculatedOrderParams) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.isExecuting, isExecuting) ||
                other.isExecuting == isExecuting));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uiNeedShowParams,
      userEnterOrderParams, calculatedOrderParams, message, isExecuting);

  @override
  String toString() {
    return 'TradeState(uiNeedShowParams: $uiNeedShowParams, userEnterOrderParams: $userEnterOrderParams, calculatedOrderParams: $calculatedOrderParams, message: $message, isExecuting: $isExecuting)';
  }
}

/// @nodoc
abstract mixin class $TradeStateCopyWith<$Res> {
  factory $TradeStateCopyWith(
          TradeState value, $Res Function(TradeState) _then) =
      _$TradeStateCopyWithImpl;
  @useResult
  $Res call(
      {UiNeedShowParams? uiNeedShowParams,
      UserEnterOrderParams? userEnterOrderParams,
      CalculatedOrderParams? calculatedOrderParams,
      Message? message,
      bool isExecuting});

  $UiNeedShowParamsCopyWith<$Res>? get uiNeedShowParams;
  $UserEnterOrderParamsCopyWith<$Res>? get userEnterOrderParams;
  $CalculatedOrderParamsCopyWith<$Res>? get calculatedOrderParams;
  $MessageCopyWith<$Res>? get message;
}

/// @nodoc
class _$TradeStateCopyWithImpl<$Res> implements $TradeStateCopyWith<$Res> {
  _$TradeStateCopyWithImpl(this._self, this._then);

  final TradeState _self;
  final $Res Function(TradeState) _then;

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uiNeedShowParams = freezed,
    Object? userEnterOrderParams = freezed,
    Object? calculatedOrderParams = freezed,
    Object? message = freezed,
    Object? isExecuting = null,
  }) {
    return _then(_self.copyWith(
      uiNeedShowParams: freezed == uiNeedShowParams
          ? _self.uiNeedShowParams
          : uiNeedShowParams // ignore: cast_nullable_to_non_nullable
              as UiNeedShowParams?,
      userEnterOrderParams: freezed == userEnterOrderParams
          ? _self.userEnterOrderParams
          : userEnterOrderParams // ignore: cast_nullable_to_non_nullable
              as UserEnterOrderParams?,
      calculatedOrderParams: freezed == calculatedOrderParams
          ? _self.calculatedOrderParams
          : calculatedOrderParams // ignore: cast_nullable_to_non_nullable
              as CalculatedOrderParams?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message?,
      isExecuting: null == isExecuting
          ? _self.isExecuting
          : isExecuting // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UiNeedShowParamsCopyWith<$Res>? get uiNeedShowParams {
    if (_self.uiNeedShowParams == null) {
      return null;
    }

    return $UiNeedShowParamsCopyWith<$Res>(_self.uiNeedShowParams!, (value) {
      return _then(_self.copyWith(uiNeedShowParams: value));
    });
  }

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEnterOrderParamsCopyWith<$Res>? get userEnterOrderParams {
    if (_self.userEnterOrderParams == null) {
      return null;
    }

    return $UserEnterOrderParamsCopyWith<$Res>(_self.userEnterOrderParams!,
        (value) {
      return _then(_self.copyWith(userEnterOrderParams: value));
    });
  }

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedOrderParamsCopyWith<$Res>? get calculatedOrderParams {
    if (_self.calculatedOrderParams == null) {
      return null;
    }

    return $CalculatedOrderParamsCopyWith<$Res>(_self.calculatedOrderParams!,
        (value) {
      return _then(_self.copyWith(calculatedOrderParams: value));
    });
  }

  /// Create a copy of TradeState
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

/// Adds pattern-matching-related methods to [TradeState].
extension TradeStatePatterns on TradeState {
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
    TResult Function(_TradeState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradeState() when $default != null:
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
    TResult Function(_TradeState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeState():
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
    TResult? Function(_TradeState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeState() when $default != null:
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
            UiNeedShowParams? uiNeedShowParams,
            UserEnterOrderParams? userEnterOrderParams,
            CalculatedOrderParams? calculatedOrderParams,
            Message? message,
            bool isExecuting)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradeState() when $default != null:
        return $default(_that.uiNeedShowParams, _that.userEnterOrderParams,
            _that.calculatedOrderParams, _that.message, _that.isExecuting);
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
            UiNeedShowParams? uiNeedShowParams,
            UserEnterOrderParams? userEnterOrderParams,
            CalculatedOrderParams? calculatedOrderParams,
            Message? message,
            bool isExecuting)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeState():
        return $default(_that.uiNeedShowParams, _that.userEnterOrderParams,
            _that.calculatedOrderParams, _that.message, _that.isExecuting);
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
            UiNeedShowParams? uiNeedShowParams,
            UserEnterOrderParams? userEnterOrderParams,
            CalculatedOrderParams? calculatedOrderParams,
            Message? message,
            bool isExecuting)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeState() when $default != null:
        return $default(_that.uiNeedShowParams, _that.userEnterOrderParams,
            _that.calculatedOrderParams, _that.message, _that.isExecuting);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TradeState implements TradeState {
  const _TradeState(
      {this.uiNeedShowParams,
      this.userEnterOrderParams,
      this.calculatedOrderParams,
      this.message,
      this.isExecuting = false});

  @override
  final UiNeedShowParams? uiNeedShowParams;
  @override
  final UserEnterOrderParams? userEnterOrderParams;
  @override
  final CalculatedOrderParams? calculatedOrderParams;
  @override
  final Message? message;
  @override
  @JsonKey()
  final bool isExecuting;

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TradeStateCopyWith<_TradeState> get copyWith =>
      __$TradeStateCopyWithImpl<_TradeState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TradeState &&
            (identical(other.uiNeedShowParams, uiNeedShowParams) ||
                other.uiNeedShowParams == uiNeedShowParams) &&
            (identical(other.userEnterOrderParams, userEnterOrderParams) ||
                other.userEnterOrderParams == userEnterOrderParams) &&
            (identical(other.calculatedOrderParams, calculatedOrderParams) ||
                other.calculatedOrderParams == calculatedOrderParams) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.isExecuting, isExecuting) ||
                other.isExecuting == isExecuting));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uiNeedShowParams,
      userEnterOrderParams, calculatedOrderParams, message, isExecuting);

  @override
  String toString() {
    return 'TradeState(uiNeedShowParams: $uiNeedShowParams, userEnterOrderParams: $userEnterOrderParams, calculatedOrderParams: $calculatedOrderParams, message: $message, isExecuting: $isExecuting)';
  }
}

/// @nodoc
abstract mixin class _$TradeStateCopyWith<$Res>
    implements $TradeStateCopyWith<$Res> {
  factory _$TradeStateCopyWith(
          _TradeState value, $Res Function(_TradeState) _then) =
      __$TradeStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {UiNeedShowParams? uiNeedShowParams,
      UserEnterOrderParams? userEnterOrderParams,
      CalculatedOrderParams? calculatedOrderParams,
      Message? message,
      bool isExecuting});

  @override
  $UiNeedShowParamsCopyWith<$Res>? get uiNeedShowParams;
  @override
  $UserEnterOrderParamsCopyWith<$Res>? get userEnterOrderParams;
  @override
  $CalculatedOrderParamsCopyWith<$Res>? get calculatedOrderParams;
  @override
  $MessageCopyWith<$Res>? get message;
}

/// @nodoc
class __$TradeStateCopyWithImpl<$Res> implements _$TradeStateCopyWith<$Res> {
  __$TradeStateCopyWithImpl(this._self, this._then);

  final _TradeState _self;
  final $Res Function(_TradeState) _then;

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? uiNeedShowParams = freezed,
    Object? userEnterOrderParams = freezed,
    Object? calculatedOrderParams = freezed,
    Object? message = freezed,
    Object? isExecuting = null,
  }) {
    return _then(_TradeState(
      uiNeedShowParams: freezed == uiNeedShowParams
          ? _self.uiNeedShowParams
          : uiNeedShowParams // ignore: cast_nullable_to_non_nullable
              as UiNeedShowParams?,
      userEnterOrderParams: freezed == userEnterOrderParams
          ? _self.userEnterOrderParams
          : userEnterOrderParams // ignore: cast_nullable_to_non_nullable
              as UserEnterOrderParams?,
      calculatedOrderParams: freezed == calculatedOrderParams
          ? _self.calculatedOrderParams
          : calculatedOrderParams // ignore: cast_nullable_to_non_nullable
              as CalculatedOrderParams?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message?,
      isExecuting: null == isExecuting
          ? _self.isExecuting
          : isExecuting // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UiNeedShowParamsCopyWith<$Res>? get uiNeedShowParams {
    if (_self.uiNeedShowParams == null) {
      return null;
    }

    return $UiNeedShowParamsCopyWith<$Res>(_self.uiNeedShowParams!, (value) {
      return _then(_self.copyWith(uiNeedShowParams: value));
    });
  }

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEnterOrderParamsCopyWith<$Res>? get userEnterOrderParams {
    if (_self.userEnterOrderParams == null) {
      return null;
    }

    return $UserEnterOrderParamsCopyWith<$Res>(_self.userEnterOrderParams!,
        (value) {
      return _then(_self.copyWith(userEnterOrderParams: value));
    });
  }

  /// Create a copy of TradeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedOrderParamsCopyWith<$Res>? get calculatedOrderParams {
    if (_self.calculatedOrderParams == null) {
      return null;
    }

    return $CalculatedOrderParamsCopyWith<$Res>(_self.calculatedOrderParams!,
        (value) {
      return _then(_self.copyWith(calculatedOrderParams: value));
    });
  }

  /// Create a copy of TradeState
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
mixin _$UiNeedShowParams {
  TradePairInfo? get pairInfo;
  CollateralInfo? get collateralInfo;
  List<KLineItem>? get kLineData;
  String? get kLineGranularity;
  IndicatorType? get kLineMainIndicator;
  SubChartType? get kLineSubIndicator;
  CandlestickStyleType? get kLineCandlestickStyle;
  bool? get isShowOrderConfirm;
  bool? get isUseAutoSwitchToMaxLeverage;
  bool? get isEnableMaxLeverageChangeAlert;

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
            (identical(other.pairInfo, pairInfo) ||
                other.pairInfo == pairInfo) &&
            (identical(other.collateralInfo, collateralInfo) ||
                other.collateralInfo == collateralInfo) &&
            const DeepCollectionEquality().equals(other.kLineData, kLineData) &&
            (identical(other.kLineGranularity, kLineGranularity) ||
                other.kLineGranularity == kLineGranularity) &&
            (identical(other.kLineMainIndicator, kLineMainIndicator) ||
                other.kLineMainIndicator == kLineMainIndicator) &&
            (identical(other.kLineSubIndicator, kLineSubIndicator) ||
                other.kLineSubIndicator == kLineSubIndicator) &&
            (identical(other.kLineCandlestickStyle, kLineCandlestickStyle) ||
                other.kLineCandlestickStyle == kLineCandlestickStyle) &&
            (identical(other.isShowOrderConfirm, isShowOrderConfirm) ||
                other.isShowOrderConfirm == isShowOrderConfirm) &&
            (identical(other.isUseAutoSwitchToMaxLeverage,
                    isUseAutoSwitchToMaxLeverage) ||
                other.isUseAutoSwitchToMaxLeverage ==
                    isUseAutoSwitchToMaxLeverage) &&
            (identical(other.isEnableMaxLeverageChangeAlert,
                    isEnableMaxLeverageChangeAlert) ||
                other.isEnableMaxLeverageChangeAlert ==
                    isEnableMaxLeverageChangeAlert));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      pairInfo,
      collateralInfo,
      const DeepCollectionEquality().hash(kLineData),
      kLineGranularity,
      kLineMainIndicator,
      kLineSubIndicator,
      kLineCandlestickStyle,
      isShowOrderConfirm,
      isUseAutoSwitchToMaxLeverage,
      isEnableMaxLeverageChangeAlert);

  @override
  String toString() {
    return 'UiNeedShowParams(pairInfo: $pairInfo, collateralInfo: $collateralInfo, kLineData: $kLineData, kLineGranularity: $kLineGranularity, kLineMainIndicator: $kLineMainIndicator, kLineSubIndicator: $kLineSubIndicator, kLineCandlestickStyle: $kLineCandlestickStyle, isShowOrderConfirm: $isShowOrderConfirm, isUseAutoSwitchToMaxLeverage: $isUseAutoSwitchToMaxLeverage, isEnableMaxLeverageChangeAlert: $isEnableMaxLeverageChangeAlert)';
  }
}

/// @nodoc
abstract mixin class $UiNeedShowParamsCopyWith<$Res> {
  factory $UiNeedShowParamsCopyWith(
          UiNeedShowParams value, $Res Function(UiNeedShowParams) _then) =
      _$UiNeedShowParamsCopyWithImpl;
  @useResult
  $Res call(
      {TradePairInfo? pairInfo,
      CollateralInfo? collateralInfo,
      List<KLineItem>? kLineData,
      String? kLineGranularity,
      IndicatorType? kLineMainIndicator,
      SubChartType? kLineSubIndicator,
      CandlestickStyleType? kLineCandlestickStyle,
      bool? isShowOrderConfirm,
      bool? isUseAutoSwitchToMaxLeverage,
      bool? isEnableMaxLeverageChangeAlert});

  $TradePairInfoCopyWith<$Res>? get pairInfo;
  $CollateralInfoCopyWith<$Res>? get collateralInfo;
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
    Object? pairInfo = freezed,
    Object? collateralInfo = freezed,
    Object? kLineData = freezed,
    Object? kLineGranularity = freezed,
    Object? kLineMainIndicator = freezed,
    Object? kLineSubIndicator = freezed,
    Object? kLineCandlestickStyle = freezed,
    Object? isShowOrderConfirm = freezed,
    Object? isUseAutoSwitchToMaxLeverage = freezed,
    Object? isEnableMaxLeverageChangeAlert = freezed,
  }) {
    return _then(_self.copyWith(
      pairInfo: freezed == pairInfo
          ? _self.pairInfo
          : pairInfo // ignore: cast_nullable_to_non_nullable
              as TradePairInfo?,
      collateralInfo: freezed == collateralInfo
          ? _self.collateralInfo
          : collateralInfo // ignore: cast_nullable_to_non_nullable
              as CollateralInfo?,
      kLineData: freezed == kLineData
          ? _self.kLineData
          : kLineData // ignore: cast_nullable_to_non_nullable
              as List<KLineItem>?,
      kLineGranularity: freezed == kLineGranularity
          ? _self.kLineGranularity
          : kLineGranularity // ignore: cast_nullable_to_non_nullable
              as String?,
      kLineMainIndicator: freezed == kLineMainIndicator
          ? _self.kLineMainIndicator
          : kLineMainIndicator // ignore: cast_nullable_to_non_nullable
              as IndicatorType?,
      kLineSubIndicator: freezed == kLineSubIndicator
          ? _self.kLineSubIndicator
          : kLineSubIndicator // ignore: cast_nullable_to_non_nullable
              as SubChartType?,
      kLineCandlestickStyle: freezed == kLineCandlestickStyle
          ? _self.kLineCandlestickStyle
          : kLineCandlestickStyle // ignore: cast_nullable_to_non_nullable
              as CandlestickStyleType?,
      isShowOrderConfirm: freezed == isShowOrderConfirm
          ? _self.isShowOrderConfirm
          : isShowOrderConfirm // ignore: cast_nullable_to_non_nullable
              as bool?,
      isUseAutoSwitchToMaxLeverage: freezed == isUseAutoSwitchToMaxLeverage
          ? _self.isUseAutoSwitchToMaxLeverage
          : isUseAutoSwitchToMaxLeverage // ignore: cast_nullable_to_non_nullable
              as bool?,
      isEnableMaxLeverageChangeAlert: freezed == isEnableMaxLeverageChangeAlert
          ? _self.isEnableMaxLeverageChangeAlert
          : isEnableMaxLeverageChangeAlert // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradePairInfoCopyWith<$Res>? get pairInfo {
    if (_self.pairInfo == null) {
      return null;
    }

    return $TradePairInfoCopyWith<$Res>(_self.pairInfo!, (value) {
      return _then(_self.copyWith(pairInfo: value));
    });
  }

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CollateralInfoCopyWith<$Res>? get collateralInfo {
    if (_self.collateralInfo == null) {
      return null;
    }

    return $CollateralInfoCopyWith<$Res>(_self.collateralInfo!, (value) {
      return _then(_self.copyWith(collateralInfo: value));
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
            TradePairInfo? pairInfo,
            CollateralInfo? collateralInfo,
            List<KLineItem>? kLineData,
            String? kLineGranularity,
            IndicatorType? kLineMainIndicator,
            SubChartType? kLineSubIndicator,
            CandlestickStyleType? kLineCandlestickStyle,
            bool? isShowOrderConfirm,
            bool? isUseAutoSwitchToMaxLeverage,
            bool? isEnableMaxLeverageChangeAlert)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams() when $default != null:
        return $default(
            _that.pairInfo,
            _that.collateralInfo,
            _that.kLineData,
            _that.kLineGranularity,
            _that.kLineMainIndicator,
            _that.kLineSubIndicator,
            _that.kLineCandlestickStyle,
            _that.isShowOrderConfirm,
            _that.isUseAutoSwitchToMaxLeverage,
            _that.isEnableMaxLeverageChangeAlert);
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
            TradePairInfo? pairInfo,
            CollateralInfo? collateralInfo,
            List<KLineItem>? kLineData,
            String? kLineGranularity,
            IndicatorType? kLineMainIndicator,
            SubChartType? kLineSubIndicator,
            CandlestickStyleType? kLineCandlestickStyle,
            bool? isShowOrderConfirm,
            bool? isUseAutoSwitchToMaxLeverage,
            bool? isEnableMaxLeverageChangeAlert)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams():
        return $default(
            _that.pairInfo,
            _that.collateralInfo,
            _that.kLineData,
            _that.kLineGranularity,
            _that.kLineMainIndicator,
            _that.kLineSubIndicator,
            _that.kLineCandlestickStyle,
            _that.isShowOrderConfirm,
            _that.isUseAutoSwitchToMaxLeverage,
            _that.isEnableMaxLeverageChangeAlert);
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
            TradePairInfo? pairInfo,
            CollateralInfo? collateralInfo,
            List<KLineItem>? kLineData,
            String? kLineGranularity,
            IndicatorType? kLineMainIndicator,
            SubChartType? kLineSubIndicator,
            CandlestickStyleType? kLineCandlestickStyle,
            bool? isShowOrderConfirm,
            bool? isUseAutoSwitchToMaxLeverage,
            bool? isEnableMaxLeverageChangeAlert)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UiNeedShowParams() when $default != null:
        return $default(
            _that.pairInfo,
            _that.collateralInfo,
            _that.kLineData,
            _that.kLineGranularity,
            _that.kLineMainIndicator,
            _that.kLineSubIndicator,
            _that.kLineCandlestickStyle,
            _that.isShowOrderConfirm,
            _that.isUseAutoSwitchToMaxLeverage,
            _that.isEnableMaxLeverageChangeAlert);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UiNeedShowParams implements UiNeedShowParams {
  const _UiNeedShowParams(
      {this.pairInfo,
      this.collateralInfo,
      final List<KLineItem>? kLineData,
      this.kLineGranularity,
      this.kLineMainIndicator,
      this.kLineSubIndicator,
      this.kLineCandlestickStyle,
      this.isShowOrderConfirm,
      this.isUseAutoSwitchToMaxLeverage,
      this.isEnableMaxLeverageChangeAlert})
      : _kLineData = kLineData;

  @override
  final TradePairInfo? pairInfo;
  @override
  final CollateralInfo? collateralInfo;
  final List<KLineItem>? _kLineData;
  @override
  List<KLineItem>? get kLineData {
    final value = _kLineData;
    if (value == null) return null;
    if (_kLineData is EqualUnmodifiableListView) return _kLineData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? kLineGranularity;
  @override
  final IndicatorType? kLineMainIndicator;
  @override
  final SubChartType? kLineSubIndicator;
  @override
  final CandlestickStyleType? kLineCandlestickStyle;
  @override
  final bool? isShowOrderConfirm;
  @override
  final bool? isUseAutoSwitchToMaxLeverage;
  @override
  final bool? isEnableMaxLeverageChangeAlert;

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
            (identical(other.pairInfo, pairInfo) ||
                other.pairInfo == pairInfo) &&
            (identical(other.collateralInfo, collateralInfo) ||
                other.collateralInfo == collateralInfo) &&
            const DeepCollectionEquality()
                .equals(other._kLineData, _kLineData) &&
            (identical(other.kLineGranularity, kLineGranularity) ||
                other.kLineGranularity == kLineGranularity) &&
            (identical(other.kLineMainIndicator, kLineMainIndicator) ||
                other.kLineMainIndicator == kLineMainIndicator) &&
            (identical(other.kLineSubIndicator, kLineSubIndicator) ||
                other.kLineSubIndicator == kLineSubIndicator) &&
            (identical(other.kLineCandlestickStyle, kLineCandlestickStyle) ||
                other.kLineCandlestickStyle == kLineCandlestickStyle) &&
            (identical(other.isShowOrderConfirm, isShowOrderConfirm) ||
                other.isShowOrderConfirm == isShowOrderConfirm) &&
            (identical(other.isUseAutoSwitchToMaxLeverage,
                    isUseAutoSwitchToMaxLeverage) ||
                other.isUseAutoSwitchToMaxLeverage ==
                    isUseAutoSwitchToMaxLeverage) &&
            (identical(other.isEnableMaxLeverageChangeAlert,
                    isEnableMaxLeverageChangeAlert) ||
                other.isEnableMaxLeverageChangeAlert ==
                    isEnableMaxLeverageChangeAlert));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      pairInfo,
      collateralInfo,
      const DeepCollectionEquality().hash(_kLineData),
      kLineGranularity,
      kLineMainIndicator,
      kLineSubIndicator,
      kLineCandlestickStyle,
      isShowOrderConfirm,
      isUseAutoSwitchToMaxLeverage,
      isEnableMaxLeverageChangeAlert);

  @override
  String toString() {
    return 'UiNeedShowParams(pairInfo: $pairInfo, collateralInfo: $collateralInfo, kLineData: $kLineData, kLineGranularity: $kLineGranularity, kLineMainIndicator: $kLineMainIndicator, kLineSubIndicator: $kLineSubIndicator, kLineCandlestickStyle: $kLineCandlestickStyle, isShowOrderConfirm: $isShowOrderConfirm, isUseAutoSwitchToMaxLeverage: $isUseAutoSwitchToMaxLeverage, isEnableMaxLeverageChangeAlert: $isEnableMaxLeverageChangeAlert)';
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
      {TradePairInfo? pairInfo,
      CollateralInfo? collateralInfo,
      List<KLineItem>? kLineData,
      String? kLineGranularity,
      IndicatorType? kLineMainIndicator,
      SubChartType? kLineSubIndicator,
      CandlestickStyleType? kLineCandlestickStyle,
      bool? isShowOrderConfirm,
      bool? isUseAutoSwitchToMaxLeverage,
      bool? isEnableMaxLeverageChangeAlert});

  @override
  $TradePairInfoCopyWith<$Res>? get pairInfo;
  @override
  $CollateralInfoCopyWith<$Res>? get collateralInfo;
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
    Object? pairInfo = freezed,
    Object? collateralInfo = freezed,
    Object? kLineData = freezed,
    Object? kLineGranularity = freezed,
    Object? kLineMainIndicator = freezed,
    Object? kLineSubIndicator = freezed,
    Object? kLineCandlestickStyle = freezed,
    Object? isShowOrderConfirm = freezed,
    Object? isUseAutoSwitchToMaxLeverage = freezed,
    Object? isEnableMaxLeverageChangeAlert = freezed,
  }) {
    return _then(_UiNeedShowParams(
      pairInfo: freezed == pairInfo
          ? _self.pairInfo
          : pairInfo // ignore: cast_nullable_to_non_nullable
              as TradePairInfo?,
      collateralInfo: freezed == collateralInfo
          ? _self.collateralInfo
          : collateralInfo // ignore: cast_nullable_to_non_nullable
              as CollateralInfo?,
      kLineData: freezed == kLineData
          ? _self._kLineData
          : kLineData // ignore: cast_nullable_to_non_nullable
              as List<KLineItem>?,
      kLineGranularity: freezed == kLineGranularity
          ? _self.kLineGranularity
          : kLineGranularity // ignore: cast_nullable_to_non_nullable
              as String?,
      kLineMainIndicator: freezed == kLineMainIndicator
          ? _self.kLineMainIndicator
          : kLineMainIndicator // ignore: cast_nullable_to_non_nullable
              as IndicatorType?,
      kLineSubIndicator: freezed == kLineSubIndicator
          ? _self.kLineSubIndicator
          : kLineSubIndicator // ignore: cast_nullable_to_non_nullable
              as SubChartType?,
      kLineCandlestickStyle: freezed == kLineCandlestickStyle
          ? _self.kLineCandlestickStyle
          : kLineCandlestickStyle // ignore: cast_nullable_to_non_nullable
              as CandlestickStyleType?,
      isShowOrderConfirm: freezed == isShowOrderConfirm
          ? _self.isShowOrderConfirm
          : isShowOrderConfirm // ignore: cast_nullable_to_non_nullable
              as bool?,
      isUseAutoSwitchToMaxLeverage: freezed == isUseAutoSwitchToMaxLeverage
          ? _self.isUseAutoSwitchToMaxLeverage
          : isUseAutoSwitchToMaxLeverage // ignore: cast_nullable_to_non_nullable
              as bool?,
      isEnableMaxLeverageChangeAlert: freezed == isEnableMaxLeverageChangeAlert
          ? _self.isEnableMaxLeverageChangeAlert
          : isEnableMaxLeverageChangeAlert // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradePairInfoCopyWith<$Res>? get pairInfo {
    if (_self.pairInfo == null) {
      return null;
    }

    return $TradePairInfoCopyWith<$Res>(_self.pairInfo!, (value) {
      return _then(_self.copyWith(pairInfo: value));
    });
  }

  /// Create a copy of UiNeedShowParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CollateralInfoCopyWith<$Res>? get collateralInfo {
    if (_self.collateralInfo == null) {
      return null;
    }

    return $CollateralInfoCopyWith<$Res>(_self.collateralInfo!, (value) {
      return _then(_self.copyWith(collateralInfo: value));
    });
  }
}

/// @nodoc
mixin _$TradePairInfo {
  String? get pairId;
  bool? get isFav;
  String? get baseToken;
  String? get quoteToken;
  String? get baseTokenLogo;
  int? get priceDecimal;
  TradePairPrice? get tradePairPrice;
  PairConfig? get pairConfig;
  String? get limitOrderPriceForUi;

  /// Create a copy of TradePairInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TradePairInfoCopyWith<TradePairInfo> get copyWith =>
      _$TradePairInfoCopyWithImpl<TradePairInfo>(
          this as TradePairInfo, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TradePairInfo &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.isFav, isFav) || other.isFav == isFav) &&
            (identical(other.baseToken, baseToken) ||
                other.baseToken == baseToken) &&
            (identical(other.quoteToken, quoteToken) ||
                other.quoteToken == quoteToken) &&
            (identical(other.baseTokenLogo, baseTokenLogo) ||
                other.baseTokenLogo == baseTokenLogo) &&
            (identical(other.priceDecimal, priceDecimal) ||
                other.priceDecimal == priceDecimal) &&
            (identical(other.tradePairPrice, tradePairPrice) ||
                other.tradePairPrice == tradePairPrice) &&
            (identical(other.pairConfig, pairConfig) ||
                other.pairConfig == pairConfig) &&
            (identical(other.limitOrderPriceForUi, limitOrderPriceForUi) ||
                other.limitOrderPriceForUi == limitOrderPriceForUi));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      pairId,
      isFav,
      baseToken,
      quoteToken,
      baseTokenLogo,
      priceDecimal,
      tradePairPrice,
      pairConfig,
      limitOrderPriceForUi);

  @override
  String toString() {
    return 'TradePairInfo(pairId: $pairId, isFav: $isFav, baseToken: $baseToken, quoteToken: $quoteToken, baseTokenLogo: $baseTokenLogo, priceDecimal: $priceDecimal, tradePairPrice: $tradePairPrice, pairConfig: $pairConfig, limitOrderPriceForUi: $limitOrderPriceForUi)';
  }
}

/// @nodoc
abstract mixin class $TradePairInfoCopyWith<$Res> {
  factory $TradePairInfoCopyWith(
          TradePairInfo value, $Res Function(TradePairInfo) _then) =
      _$TradePairInfoCopyWithImpl;
  @useResult
  $Res call(
      {String? pairId,
      bool? isFav,
      String? baseToken,
      String? quoteToken,
      String? baseTokenLogo,
      int? priceDecimal,
      TradePairPrice? tradePairPrice,
      PairConfig? pairConfig,
      String? limitOrderPriceForUi});

  $TradePairPriceCopyWith<$Res>? get tradePairPrice;
  $PairConfigCopyWith<$Res>? get pairConfig;
}

/// @nodoc
class _$TradePairInfoCopyWithImpl<$Res>
    implements $TradePairInfoCopyWith<$Res> {
  _$TradePairInfoCopyWithImpl(this._self, this._then);

  final TradePairInfo _self;
  final $Res Function(TradePairInfo) _then;

  /// Create a copy of TradePairInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = freezed,
    Object? isFav = freezed,
    Object? baseToken = freezed,
    Object? quoteToken = freezed,
    Object? baseTokenLogo = freezed,
    Object? priceDecimal = freezed,
    Object? tradePairPrice = freezed,
    Object? pairConfig = freezed,
    Object? limitOrderPriceForUi = freezed,
  }) {
    return _then(_self.copyWith(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      isFav: freezed == isFav
          ? _self.isFav
          : isFav // ignore: cast_nullable_to_non_nullable
              as bool?,
      baseToken: freezed == baseToken
          ? _self.baseToken
          : baseToken // ignore: cast_nullable_to_non_nullable
              as String?,
      quoteToken: freezed == quoteToken
          ? _self.quoteToken
          : quoteToken // ignore: cast_nullable_to_non_nullable
              as String?,
      baseTokenLogo: freezed == baseTokenLogo
          ? _self.baseTokenLogo
          : baseTokenLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      priceDecimal: freezed == priceDecimal
          ? _self.priceDecimal
          : priceDecimal // ignore: cast_nullable_to_non_nullable
              as int?,
      tradePairPrice: freezed == tradePairPrice
          ? _self.tradePairPrice
          : tradePairPrice // ignore: cast_nullable_to_non_nullable
              as TradePairPrice?,
      pairConfig: freezed == pairConfig
          ? _self.pairConfig
          : pairConfig // ignore: cast_nullable_to_non_nullable
              as PairConfig?,
      limitOrderPriceForUi: freezed == limitOrderPriceForUi
          ? _self.limitOrderPriceForUi
          : limitOrderPriceForUi // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of TradePairInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradePairPriceCopyWith<$Res>? get tradePairPrice {
    if (_self.tradePairPrice == null) {
      return null;
    }

    return $TradePairPriceCopyWith<$Res>(_self.tradePairPrice!, (value) {
      return _then(_self.copyWith(tradePairPrice: value));
    });
  }

  /// Create a copy of TradePairInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PairConfigCopyWith<$Res>? get pairConfig {
    if (_self.pairConfig == null) {
      return null;
    }

    return $PairConfigCopyWith<$Res>(_self.pairConfig!, (value) {
      return _then(_self.copyWith(pairConfig: value));
    });
  }
}

/// Adds pattern-matching-related methods to [TradePairInfo].
extension TradePairInfoPatterns on TradePairInfo {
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
    TResult Function(_TradePairInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradePairInfo() when $default != null:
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
    TResult Function(_TradePairInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradePairInfo():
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
    TResult? Function(_TradePairInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradePairInfo() when $default != null:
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
            String? pairId,
            bool? isFav,
            String? baseToken,
            String? quoteToken,
            String? baseTokenLogo,
            int? priceDecimal,
            TradePairPrice? tradePairPrice,
            PairConfig? pairConfig,
            String? limitOrderPriceForUi)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradePairInfo() when $default != null:
        return $default(
            _that.pairId,
            _that.isFav,
            _that.baseToken,
            _that.quoteToken,
            _that.baseTokenLogo,
            _that.priceDecimal,
            _that.tradePairPrice,
            _that.pairConfig,
            _that.limitOrderPriceForUi);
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
            String? pairId,
            bool? isFav,
            String? baseToken,
            String? quoteToken,
            String? baseTokenLogo,
            int? priceDecimal,
            TradePairPrice? tradePairPrice,
            PairConfig? pairConfig,
            String? limitOrderPriceForUi)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradePairInfo():
        return $default(
            _that.pairId,
            _that.isFav,
            _that.baseToken,
            _that.quoteToken,
            _that.baseTokenLogo,
            _that.priceDecimal,
            _that.tradePairPrice,
            _that.pairConfig,
            _that.limitOrderPriceForUi);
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
            String? pairId,
            bool? isFav,
            String? baseToken,
            String? quoteToken,
            String? baseTokenLogo,
            int? priceDecimal,
            TradePairPrice? tradePairPrice,
            PairConfig? pairConfig,
            String? limitOrderPriceForUi)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradePairInfo() when $default != null:
        return $default(
            _that.pairId,
            _that.isFav,
            _that.baseToken,
            _that.quoteToken,
            _that.baseTokenLogo,
            _that.priceDecimal,
            _that.tradePairPrice,
            _that.pairConfig,
            _that.limitOrderPriceForUi);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TradePairInfo implements TradePairInfo {
  const _TradePairInfo(
      {this.pairId,
      this.isFav,
      this.baseToken,
      this.quoteToken,
      this.baseTokenLogo,
      this.priceDecimal,
      this.tradePairPrice,
      this.pairConfig,
      this.limitOrderPriceForUi});

  @override
  final String? pairId;
  @override
  final bool? isFav;
  @override
  final String? baseToken;
  @override
  final String? quoteToken;
  @override
  final String? baseTokenLogo;
  @override
  final int? priceDecimal;
  @override
  final TradePairPrice? tradePairPrice;
  @override
  final PairConfig? pairConfig;
  @override
  final String? limitOrderPriceForUi;

  /// Create a copy of TradePairInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TradePairInfoCopyWith<_TradePairInfo> get copyWith =>
      __$TradePairInfoCopyWithImpl<_TradePairInfo>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TradePairInfo &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.isFav, isFav) || other.isFav == isFav) &&
            (identical(other.baseToken, baseToken) ||
                other.baseToken == baseToken) &&
            (identical(other.quoteToken, quoteToken) ||
                other.quoteToken == quoteToken) &&
            (identical(other.baseTokenLogo, baseTokenLogo) ||
                other.baseTokenLogo == baseTokenLogo) &&
            (identical(other.priceDecimal, priceDecimal) ||
                other.priceDecimal == priceDecimal) &&
            (identical(other.tradePairPrice, tradePairPrice) ||
                other.tradePairPrice == tradePairPrice) &&
            (identical(other.pairConfig, pairConfig) ||
                other.pairConfig == pairConfig) &&
            (identical(other.limitOrderPriceForUi, limitOrderPriceForUi) ||
                other.limitOrderPriceForUi == limitOrderPriceForUi));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      pairId,
      isFav,
      baseToken,
      quoteToken,
      baseTokenLogo,
      priceDecimal,
      tradePairPrice,
      pairConfig,
      limitOrderPriceForUi);

  @override
  String toString() {
    return 'TradePairInfo(pairId: $pairId, isFav: $isFav, baseToken: $baseToken, quoteToken: $quoteToken, baseTokenLogo: $baseTokenLogo, priceDecimal: $priceDecimal, tradePairPrice: $tradePairPrice, pairConfig: $pairConfig, limitOrderPriceForUi: $limitOrderPriceForUi)';
  }
}

/// @nodoc
abstract mixin class _$TradePairInfoCopyWith<$Res>
    implements $TradePairInfoCopyWith<$Res> {
  factory _$TradePairInfoCopyWith(
          _TradePairInfo value, $Res Function(_TradePairInfo) _then) =
      __$TradePairInfoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? pairId,
      bool? isFav,
      String? baseToken,
      String? quoteToken,
      String? baseTokenLogo,
      int? priceDecimal,
      TradePairPrice? tradePairPrice,
      PairConfig? pairConfig,
      String? limitOrderPriceForUi});

  @override
  $TradePairPriceCopyWith<$Res>? get tradePairPrice;
  @override
  $PairConfigCopyWith<$Res>? get pairConfig;
}

/// @nodoc
class __$TradePairInfoCopyWithImpl<$Res>
    implements _$TradePairInfoCopyWith<$Res> {
  __$TradePairInfoCopyWithImpl(this._self, this._then);

  final _TradePairInfo _self;
  final $Res Function(_TradePairInfo) _then;

  /// Create a copy of TradePairInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? isFav = freezed,
    Object? baseToken = freezed,
    Object? quoteToken = freezed,
    Object? baseTokenLogo = freezed,
    Object? priceDecimal = freezed,
    Object? tradePairPrice = freezed,
    Object? pairConfig = freezed,
    Object? limitOrderPriceForUi = freezed,
  }) {
    return _then(_TradePairInfo(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      isFav: freezed == isFav
          ? _self.isFav
          : isFav // ignore: cast_nullable_to_non_nullable
              as bool?,
      baseToken: freezed == baseToken
          ? _self.baseToken
          : baseToken // ignore: cast_nullable_to_non_nullable
              as String?,
      quoteToken: freezed == quoteToken
          ? _self.quoteToken
          : quoteToken // ignore: cast_nullable_to_non_nullable
              as String?,
      baseTokenLogo: freezed == baseTokenLogo
          ? _self.baseTokenLogo
          : baseTokenLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      priceDecimal: freezed == priceDecimal
          ? _self.priceDecimal
          : priceDecimal // ignore: cast_nullable_to_non_nullable
              as int?,
      tradePairPrice: freezed == tradePairPrice
          ? _self.tradePairPrice
          : tradePairPrice // ignore: cast_nullable_to_non_nullable
              as TradePairPrice?,
      pairConfig: freezed == pairConfig
          ? _self.pairConfig
          : pairConfig // ignore: cast_nullable_to_non_nullable
              as PairConfig?,
      limitOrderPriceForUi: freezed == limitOrderPriceForUi
          ? _self.limitOrderPriceForUi
          : limitOrderPriceForUi // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of TradePairInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradePairPriceCopyWith<$Res>? get tradePairPrice {
    if (_self.tradePairPrice == null) {
      return null;
    }

    return $TradePairPriceCopyWith<$Res>(_self.tradePairPrice!, (value) {
      return _then(_self.copyWith(tradePairPrice: value));
    });
  }

  /// Create a copy of TradePairInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PairConfigCopyWith<$Res>? get pairConfig {
    if (_self.pairConfig == null) {
      return null;
    }

    return $PairConfigCopyWith<$Res>(_self.pairConfig!, (value) {
      return _then(_self.copyWith(pairConfig: value));
    });
  }
}

/// @nodoc
mixin _$TradePairPrice {
  String? get pairId;
  String? get price;
  String? get volume24;
  String? get changePercentage;
  String? get fundingFeeRate;

  /// Create a copy of TradePairPrice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TradePairPriceCopyWith<TradePairPrice> get copyWith =>
      _$TradePairPriceCopyWithImpl<TradePairPrice>(
          this as TradePairPrice, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TradePairPrice &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.volume24, volume24) ||
                other.volume24 == volume24) &&
            (identical(other.changePercentage, changePercentage) ||
                other.changePercentage == changePercentage) &&
            (identical(other.fundingFeeRate, fundingFeeRate) ||
                other.fundingFeeRate == fundingFeeRate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, pairId, price, volume24, changePercentage, fundingFeeRate);

  @override
  String toString() {
    return 'TradePairPrice(pairId: $pairId, price: $price, volume24: $volume24, changePercentage: $changePercentage, fundingFeeRate: $fundingFeeRate)';
  }
}

/// @nodoc
abstract mixin class $TradePairPriceCopyWith<$Res> {
  factory $TradePairPriceCopyWith(
          TradePairPrice value, $Res Function(TradePairPrice) _then) =
      _$TradePairPriceCopyWithImpl;
  @useResult
  $Res call(
      {String? pairId,
      String? price,
      String? volume24,
      String? changePercentage,
      String? fundingFeeRate});
}

/// @nodoc
class _$TradePairPriceCopyWithImpl<$Res>
    implements $TradePairPriceCopyWith<$Res> {
  _$TradePairPriceCopyWithImpl(this._self, this._then);

  final TradePairPrice _self;
  final $Res Function(TradePairPrice) _then;

  /// Create a copy of TradePairPrice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = freezed,
    Object? price = freezed,
    Object? volume24 = freezed,
    Object? changePercentage = freezed,
    Object? fundingFeeRate = freezed,
  }) {
    return _then(_self.copyWith(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      volume24: freezed == volume24
          ? _self.volume24
          : volume24 // ignore: cast_nullable_to_non_nullable
              as String?,
      changePercentage: freezed == changePercentage
          ? _self.changePercentage
          : changePercentage // ignore: cast_nullable_to_non_nullable
              as String?,
      fundingFeeRate: freezed == fundingFeeRate
          ? _self.fundingFeeRate
          : fundingFeeRate // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TradePairPrice].
extension TradePairPricePatterns on TradePairPrice {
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
    TResult Function(_TradePairPrice value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradePairPrice() when $default != null:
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
    TResult Function(_TradePairPrice value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradePairPrice():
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
    TResult? Function(_TradePairPrice value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradePairPrice() when $default != null:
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
    TResult Function(String? pairId, String? price, String? volume24,
            String? changePercentage, String? fundingFeeRate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradePairPrice() when $default != null:
        return $default(_that.pairId, _that.price, _that.volume24,
            _that.changePercentage, _that.fundingFeeRate);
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
    TResult Function(String? pairId, String? price, String? volume24,
            String? changePercentage, String? fundingFeeRate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradePairPrice():
        return $default(_that.pairId, _that.price, _that.volume24,
            _that.changePercentage, _that.fundingFeeRate);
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
    TResult? Function(String? pairId, String? price, String? volume24,
            String? changePercentage, String? fundingFeeRate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradePairPrice() when $default != null:
        return $default(_that.pairId, _that.price, _that.volume24,
            _that.changePercentage, _that.fundingFeeRate);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TradePairPrice implements TradePairPrice {
  const _TradePairPrice(
      {this.pairId,
      this.price,
      this.volume24,
      this.changePercentage,
      this.fundingFeeRate});

  @override
  final String? pairId;
  @override
  final String? price;
  @override
  final String? volume24;
  @override
  final String? changePercentage;
  @override
  final String? fundingFeeRate;

  /// Create a copy of TradePairPrice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TradePairPriceCopyWith<_TradePairPrice> get copyWith =>
      __$TradePairPriceCopyWithImpl<_TradePairPrice>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TradePairPrice &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.volume24, volume24) ||
                other.volume24 == volume24) &&
            (identical(other.changePercentage, changePercentage) ||
                other.changePercentage == changePercentage) &&
            (identical(other.fundingFeeRate, fundingFeeRate) ||
                other.fundingFeeRate == fundingFeeRate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, pairId, price, volume24, changePercentage, fundingFeeRate);

  @override
  String toString() {
    return 'TradePairPrice(pairId: $pairId, price: $price, volume24: $volume24, changePercentage: $changePercentage, fundingFeeRate: $fundingFeeRate)';
  }
}

/// @nodoc
abstract mixin class _$TradePairPriceCopyWith<$Res>
    implements $TradePairPriceCopyWith<$Res> {
  factory _$TradePairPriceCopyWith(
          _TradePairPrice value, $Res Function(_TradePairPrice) _then) =
      __$TradePairPriceCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? pairId,
      String? price,
      String? volume24,
      String? changePercentage,
      String? fundingFeeRate});
}

/// @nodoc
class __$TradePairPriceCopyWithImpl<$Res>
    implements _$TradePairPriceCopyWith<$Res> {
  __$TradePairPriceCopyWithImpl(this._self, this._then);

  final _TradePairPrice _self;
  final $Res Function(_TradePairPrice) _then;

  /// Create a copy of TradePairPrice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? price = freezed,
    Object? volume24 = freezed,
    Object? changePercentage = freezed,
    Object? fundingFeeRate = freezed,
  }) {
    return _then(_TradePairPrice(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      volume24: freezed == volume24
          ? _self.volume24
          : volume24 // ignore: cast_nullable_to_non_nullable
              as String?,
      changePercentage: freezed == changePercentage
          ? _self.changePercentage
          : changePercentage // ignore: cast_nullable_to_non_nullable
              as String?,
      fundingFeeRate: freezed == fundingFeeRate
          ? _self.fundingFeeRate
          : fundingFeeRate // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$CollateralInfo {
  List<TradeCollateralListItem>? get collateralList;
  CrossMarginReview? get crossMarginReview;
  String? get collateralAmount;
  String? get flatFee;
  String? get slippageFee;

  /// Create a copy of CollateralInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollateralInfoCopyWith<CollateralInfo> get copyWith =>
      _$CollateralInfoCopyWithImpl<CollateralInfo>(
          this as CollateralInfo, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollateralInfo &&
            const DeepCollectionEquality()
                .equals(other.collateralList, collateralList) &&
            (identical(other.crossMarginReview, crossMarginReview) ||
                other.crossMarginReview == crossMarginReview) &&
            (identical(other.collateralAmount, collateralAmount) ||
                other.collateralAmount == collateralAmount) &&
            (identical(other.flatFee, flatFee) || other.flatFee == flatFee) &&
            (identical(other.slippageFee, slippageFee) ||
                other.slippageFee == slippageFee));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(collateralList),
      crossMarginReview,
      collateralAmount,
      flatFee,
      slippageFee);

  @override
  String toString() {
    return 'CollateralInfo(collateralList: $collateralList, crossMarginReview: $crossMarginReview, collateralAmount: $collateralAmount, flatFee: $flatFee, slippageFee: $slippageFee)';
  }
}

/// @nodoc
abstract mixin class $CollateralInfoCopyWith<$Res> {
  factory $CollateralInfoCopyWith(
          CollateralInfo value, $Res Function(CollateralInfo) _then) =
      _$CollateralInfoCopyWithImpl;
  @useResult
  $Res call(
      {List<TradeCollateralListItem>? collateralList,
      CrossMarginReview? crossMarginReview,
      String? collateralAmount,
      String? flatFee,
      String? slippageFee});

  $CrossMarginReviewCopyWith<$Res>? get crossMarginReview;
}

/// @nodoc
class _$CollateralInfoCopyWithImpl<$Res>
    implements $CollateralInfoCopyWith<$Res> {
  _$CollateralInfoCopyWithImpl(this._self, this._then);

  final CollateralInfo _self;
  final $Res Function(CollateralInfo) _then;

  /// Create a copy of CollateralInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? collateralList = freezed,
    Object? crossMarginReview = freezed,
    Object? collateralAmount = freezed,
    Object? flatFee = freezed,
    Object? slippageFee = freezed,
  }) {
    return _then(_self.copyWith(
      collateralList: freezed == collateralList
          ? _self.collateralList
          : collateralList // ignore: cast_nullable_to_non_nullable
              as List<TradeCollateralListItem>?,
      crossMarginReview: freezed == crossMarginReview
          ? _self.crossMarginReview
          : crossMarginReview // ignore: cast_nullable_to_non_nullable
              as CrossMarginReview?,
      collateralAmount: freezed == collateralAmount
          ? _self.collateralAmount
          : collateralAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      flatFee: freezed == flatFee
          ? _self.flatFee
          : flatFee // ignore: cast_nullable_to_non_nullable
              as String?,
      slippageFee: freezed == slippageFee
          ? _self.slippageFee
          : slippageFee // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of CollateralInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CrossMarginReviewCopyWith<$Res>? get crossMarginReview {
    if (_self.crossMarginReview == null) {
      return null;
    }

    return $CrossMarginReviewCopyWith<$Res>(_self.crossMarginReview!, (value) {
      return _then(_self.copyWith(crossMarginReview: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CollateralInfo].
extension CollateralInfoPatterns on CollateralInfo {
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
    TResult Function(_CollateralInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CollateralInfo() when $default != null:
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
    TResult Function(_CollateralInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollateralInfo():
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
    TResult? Function(_CollateralInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollateralInfo() when $default != null:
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
            List<TradeCollateralListItem>? collateralList,
            CrossMarginReview? crossMarginReview,
            String? collateralAmount,
            String? flatFee,
            String? slippageFee)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CollateralInfo() when $default != null:
        return $default(_that.collateralList, _that.crossMarginReview,
            _that.collateralAmount, _that.flatFee, _that.slippageFee);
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
            List<TradeCollateralListItem>? collateralList,
            CrossMarginReview? crossMarginReview,
            String? collateralAmount,
            String? flatFee,
            String? slippageFee)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollateralInfo():
        return $default(_that.collateralList, _that.crossMarginReview,
            _that.collateralAmount, _that.flatFee, _that.slippageFee);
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
            List<TradeCollateralListItem>? collateralList,
            CrossMarginReview? crossMarginReview,
            String? collateralAmount,
            String? flatFee,
            String? slippageFee)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollateralInfo() when $default != null:
        return $default(_that.collateralList, _that.crossMarginReview,
            _that.collateralAmount, _that.flatFee, _that.slippageFee);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CollateralInfo implements CollateralInfo {
  const _CollateralInfo(
      {final List<TradeCollateralListItem>? collateralList,
      this.crossMarginReview,
      this.collateralAmount,
      this.flatFee,
      this.slippageFee})
      : _collateralList = collateralList;

  final List<TradeCollateralListItem>? _collateralList;
  @override
  List<TradeCollateralListItem>? get collateralList {
    final value = _collateralList;
    if (value == null) return null;
    if (_collateralList is EqualUnmodifiableListView) return _collateralList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final CrossMarginReview? crossMarginReview;
  @override
  final String? collateralAmount;
  @override
  final String? flatFee;
  @override
  final String? slippageFee;

  /// Create a copy of CollateralInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CollateralInfoCopyWith<_CollateralInfo> get copyWith =>
      __$CollateralInfoCopyWithImpl<_CollateralInfo>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CollateralInfo &&
            const DeepCollectionEquality()
                .equals(other._collateralList, _collateralList) &&
            (identical(other.crossMarginReview, crossMarginReview) ||
                other.crossMarginReview == crossMarginReview) &&
            (identical(other.collateralAmount, collateralAmount) ||
                other.collateralAmount == collateralAmount) &&
            (identical(other.flatFee, flatFee) || other.flatFee == flatFee) &&
            (identical(other.slippageFee, slippageFee) ||
                other.slippageFee == slippageFee));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_collateralList),
      crossMarginReview,
      collateralAmount,
      flatFee,
      slippageFee);

  @override
  String toString() {
    return 'CollateralInfo(collateralList: $collateralList, crossMarginReview: $crossMarginReview, collateralAmount: $collateralAmount, flatFee: $flatFee, slippageFee: $slippageFee)';
  }
}

/// @nodoc
abstract mixin class _$CollateralInfoCopyWith<$Res>
    implements $CollateralInfoCopyWith<$Res> {
  factory _$CollateralInfoCopyWith(
          _CollateralInfo value, $Res Function(_CollateralInfo) _then) =
      __$CollateralInfoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<TradeCollateralListItem>? collateralList,
      CrossMarginReview? crossMarginReview,
      String? collateralAmount,
      String? flatFee,
      String? slippageFee});

  @override
  $CrossMarginReviewCopyWith<$Res>? get crossMarginReview;
}

/// @nodoc
class __$CollateralInfoCopyWithImpl<$Res>
    implements _$CollateralInfoCopyWith<$Res> {
  __$CollateralInfoCopyWithImpl(this._self, this._then);

  final _CollateralInfo _self;
  final $Res Function(_CollateralInfo) _then;

  /// Create a copy of CollateralInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? collateralList = freezed,
    Object? crossMarginReview = freezed,
    Object? collateralAmount = freezed,
    Object? flatFee = freezed,
    Object? slippageFee = freezed,
  }) {
    return _then(_CollateralInfo(
      collateralList: freezed == collateralList
          ? _self._collateralList
          : collateralList // ignore: cast_nullable_to_non_nullable
              as List<TradeCollateralListItem>?,
      crossMarginReview: freezed == crossMarginReview
          ? _self.crossMarginReview
          : crossMarginReview // ignore: cast_nullable_to_non_nullable
              as CrossMarginReview?,
      collateralAmount: freezed == collateralAmount
          ? _self.collateralAmount
          : collateralAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      flatFee: freezed == flatFee
          ? _self.flatFee
          : flatFee // ignore: cast_nullable_to_non_nullable
              as String?,
      slippageFee: freezed == slippageFee
          ? _self.slippageFee
          : slippageFee // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of CollateralInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CrossMarginReviewCopyWith<$Res>? get crossMarginReview {
    if (_self.crossMarginReview == null) {
      return null;
    }

    return $CrossMarginReviewCopyWith<$Res>(_self.crossMarginReview!, (value) {
      return _then(_self.copyWith(crossMarginReview: value));
    });
  }
}

/// @nodoc
mixin _$TradeCollateralListItem {
  String? get coinCode;
  String? get tokenLogo;
  String? get tokenName;
  String? get tokenFullName;
  String? get balance;
  String? get balanceOfU;
  String? get crossBalance;
  String? get crossBalanceOfU;
  int? get poolId;
  int? get decimal;
  String? get hairCut;
  String? get balanceFreezeForCross;
  String? get balanceFreezeForIsolated;
  String? get price;

  /// Create a copy of TradeCollateralListItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TradeCollateralListItemCopyWith<TradeCollateralListItem> get copyWith =>
      _$TradeCollateralListItemCopyWithImpl<TradeCollateralListItem>(
          this as TradeCollateralListItem, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TradeCollateralListItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.tokenLogo, tokenLogo) ||
                other.tokenLogo == tokenLogo) &&
            (identical(other.tokenName, tokenName) ||
                other.tokenName == tokenName) &&
            (identical(other.tokenFullName, tokenFullName) ||
                other.tokenFullName == tokenFullName) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.balanceOfU, balanceOfU) ||
                other.balanceOfU == balanceOfU) &&
            (identical(other.crossBalance, crossBalance) ||
                other.crossBalance == crossBalance) &&
            (identical(other.crossBalanceOfU, crossBalanceOfU) ||
                other.crossBalanceOfU == crossBalanceOfU) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.decimal, decimal) || other.decimal == decimal) &&
            (identical(other.hairCut, hairCut) || other.hairCut == hairCut) &&
            (identical(other.balanceFreezeForCross, balanceFreezeForCross) ||
                other.balanceFreezeForCross == balanceFreezeForCross) &&
            (identical(
                    other.balanceFreezeForIsolated, balanceFreezeForIsolated) ||
                other.balanceFreezeForIsolated == balanceFreezeForIsolated) &&
            (identical(other.price, price) || other.price == price));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      coinCode,
      tokenLogo,
      tokenName,
      tokenFullName,
      balance,
      balanceOfU,
      crossBalance,
      crossBalanceOfU,
      poolId,
      decimal,
      hairCut,
      balanceFreezeForCross,
      balanceFreezeForIsolated,
      price);

  @override
  String toString() {
    return 'TradeCollateralListItem(coinCode: $coinCode, tokenLogo: $tokenLogo, tokenName: $tokenName, tokenFullName: $tokenFullName, balance: $balance, balanceOfU: $balanceOfU, crossBalance: $crossBalance, crossBalanceOfU: $crossBalanceOfU, poolId: $poolId, decimal: $decimal, hairCut: $hairCut, balanceFreezeForCross: $balanceFreezeForCross, balanceFreezeForIsolated: $balanceFreezeForIsolated, price: $price)';
  }
}

/// @nodoc
abstract mixin class $TradeCollateralListItemCopyWith<$Res> {
  factory $TradeCollateralListItemCopyWith(TradeCollateralListItem value,
          $Res Function(TradeCollateralListItem) _then) =
      _$TradeCollateralListItemCopyWithImpl;
  @useResult
  $Res call(
      {String? coinCode,
      String? tokenLogo,
      String? tokenName,
      String? tokenFullName,
      String? balance,
      String? balanceOfU,
      String? crossBalance,
      String? crossBalanceOfU,
      int? poolId,
      int? decimal,
      String? hairCut,
      String? balanceFreezeForCross,
      String? balanceFreezeForIsolated,
      String? price});
}

/// @nodoc
class _$TradeCollateralListItemCopyWithImpl<$Res>
    implements $TradeCollateralListItemCopyWith<$Res> {
  _$TradeCollateralListItemCopyWithImpl(this._self, this._then);

  final TradeCollateralListItem _self;
  final $Res Function(TradeCollateralListItem) _then;

  /// Create a copy of TradeCollateralListItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? coinCode = freezed,
    Object? tokenLogo = freezed,
    Object? tokenName = freezed,
    Object? tokenFullName = freezed,
    Object? balance = freezed,
    Object? balanceOfU = freezed,
    Object? crossBalance = freezed,
    Object? crossBalanceOfU = freezed,
    Object? poolId = freezed,
    Object? decimal = freezed,
    Object? hairCut = freezed,
    Object? balanceFreezeForCross = freezed,
    Object? balanceFreezeForIsolated = freezed,
    Object? price = freezed,
  }) {
    return _then(_self.copyWith(
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenLogo: freezed == tokenLogo
          ? _self.tokenLogo
          : tokenLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenName: freezed == tokenName
          ? _self.tokenName
          : tokenName // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenFullName: freezed == tokenFullName
          ? _self.tokenFullName
          : tokenFullName // ignore: cast_nullable_to_non_nullable
              as String?,
      balance: freezed == balance
          ? _self.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceOfU: freezed == balanceOfU
          ? _self.balanceOfU
          : balanceOfU // ignore: cast_nullable_to_non_nullable
              as String?,
      crossBalance: freezed == crossBalance
          ? _self.crossBalance
          : crossBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      crossBalanceOfU: freezed == crossBalanceOfU
          ? _self.crossBalanceOfU
          : crossBalanceOfU // ignore: cast_nullable_to_non_nullable
              as String?,
      poolId: freezed == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int?,
      decimal: freezed == decimal
          ? _self.decimal
          : decimal // ignore: cast_nullable_to_non_nullable
              as int?,
      hairCut: freezed == hairCut
          ? _self.hairCut
          : hairCut // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceFreezeForCross: freezed == balanceFreezeForCross
          ? _self.balanceFreezeForCross
          : balanceFreezeForCross // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceFreezeForIsolated: freezed == balanceFreezeForIsolated
          ? _self.balanceFreezeForIsolated
          : balanceFreezeForIsolated // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TradeCollateralListItem].
extension TradeCollateralListItemPatterns on TradeCollateralListItem {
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
    TResult Function(_TradeCollateralListItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradeCollateralListItem() when $default != null:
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
    TResult Function(_TradeCollateralListItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeCollateralListItem():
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
    TResult? Function(_TradeCollateralListItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeCollateralListItem() when $default != null:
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
            String? coinCode,
            String? tokenLogo,
            String? tokenName,
            String? tokenFullName,
            String? balance,
            String? balanceOfU,
            String? crossBalance,
            String? crossBalanceOfU,
            int? poolId,
            int? decimal,
            String? hairCut,
            String? balanceFreezeForCross,
            String? balanceFreezeForIsolated,
            String? price)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradeCollateralListItem() when $default != null:
        return $default(
            _that.coinCode,
            _that.tokenLogo,
            _that.tokenName,
            _that.tokenFullName,
            _that.balance,
            _that.balanceOfU,
            _that.crossBalance,
            _that.crossBalanceOfU,
            _that.poolId,
            _that.decimal,
            _that.hairCut,
            _that.balanceFreezeForCross,
            _that.balanceFreezeForIsolated,
            _that.price);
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
            String? coinCode,
            String? tokenLogo,
            String? tokenName,
            String? tokenFullName,
            String? balance,
            String? balanceOfU,
            String? crossBalance,
            String? crossBalanceOfU,
            int? poolId,
            int? decimal,
            String? hairCut,
            String? balanceFreezeForCross,
            String? balanceFreezeForIsolated,
            String? price)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeCollateralListItem():
        return $default(
            _that.coinCode,
            _that.tokenLogo,
            _that.tokenName,
            _that.tokenFullName,
            _that.balance,
            _that.balanceOfU,
            _that.crossBalance,
            _that.crossBalanceOfU,
            _that.poolId,
            _that.decimal,
            _that.hairCut,
            _that.balanceFreezeForCross,
            _that.balanceFreezeForIsolated,
            _that.price);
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
            String? coinCode,
            String? tokenLogo,
            String? tokenName,
            String? tokenFullName,
            String? balance,
            String? balanceOfU,
            String? crossBalance,
            String? crossBalanceOfU,
            int? poolId,
            int? decimal,
            String? hairCut,
            String? balanceFreezeForCross,
            String? balanceFreezeForIsolated,
            String? price)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeCollateralListItem() when $default != null:
        return $default(
            _that.coinCode,
            _that.tokenLogo,
            _that.tokenName,
            _that.tokenFullName,
            _that.balance,
            _that.balanceOfU,
            _that.crossBalance,
            _that.crossBalanceOfU,
            _that.poolId,
            _that.decimal,
            _that.hairCut,
            _that.balanceFreezeForCross,
            _that.balanceFreezeForIsolated,
            _that.price);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TradeCollateralListItem implements TradeCollateralListItem {
  const _TradeCollateralListItem(
      {this.coinCode,
      this.tokenLogo,
      this.tokenName,
      this.tokenFullName,
      this.balance,
      this.balanceOfU,
      this.crossBalance,
      this.crossBalanceOfU,
      this.poolId,
      this.decimal,
      this.hairCut,
      this.balanceFreezeForCross,
      this.balanceFreezeForIsolated,
      this.price});

  @override
  final String? coinCode;
  @override
  final String? tokenLogo;
  @override
  final String? tokenName;
  @override
  final String? tokenFullName;
  @override
  final String? balance;
  @override
  final String? balanceOfU;
  @override
  final String? crossBalance;
  @override
  final String? crossBalanceOfU;
  @override
  final int? poolId;
  @override
  final int? decimal;
  @override
  final String? hairCut;
  @override
  final String? balanceFreezeForCross;
  @override
  final String? balanceFreezeForIsolated;
  @override
  final String? price;

  /// Create a copy of TradeCollateralListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TradeCollateralListItemCopyWith<_TradeCollateralListItem> get copyWith =>
      __$TradeCollateralListItemCopyWithImpl<_TradeCollateralListItem>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TradeCollateralListItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.tokenLogo, tokenLogo) ||
                other.tokenLogo == tokenLogo) &&
            (identical(other.tokenName, tokenName) ||
                other.tokenName == tokenName) &&
            (identical(other.tokenFullName, tokenFullName) ||
                other.tokenFullName == tokenFullName) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.balanceOfU, balanceOfU) ||
                other.balanceOfU == balanceOfU) &&
            (identical(other.crossBalance, crossBalance) ||
                other.crossBalance == crossBalance) &&
            (identical(other.crossBalanceOfU, crossBalanceOfU) ||
                other.crossBalanceOfU == crossBalanceOfU) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.decimal, decimal) || other.decimal == decimal) &&
            (identical(other.hairCut, hairCut) || other.hairCut == hairCut) &&
            (identical(other.balanceFreezeForCross, balanceFreezeForCross) ||
                other.balanceFreezeForCross == balanceFreezeForCross) &&
            (identical(
                    other.balanceFreezeForIsolated, balanceFreezeForIsolated) ||
                other.balanceFreezeForIsolated == balanceFreezeForIsolated) &&
            (identical(other.price, price) || other.price == price));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      coinCode,
      tokenLogo,
      tokenName,
      tokenFullName,
      balance,
      balanceOfU,
      crossBalance,
      crossBalanceOfU,
      poolId,
      decimal,
      hairCut,
      balanceFreezeForCross,
      balanceFreezeForIsolated,
      price);

  @override
  String toString() {
    return 'TradeCollateralListItem(coinCode: $coinCode, tokenLogo: $tokenLogo, tokenName: $tokenName, tokenFullName: $tokenFullName, balance: $balance, balanceOfU: $balanceOfU, crossBalance: $crossBalance, crossBalanceOfU: $crossBalanceOfU, poolId: $poolId, decimal: $decimal, hairCut: $hairCut, balanceFreezeForCross: $balanceFreezeForCross, balanceFreezeForIsolated: $balanceFreezeForIsolated, price: $price)';
  }
}

/// @nodoc
abstract mixin class _$TradeCollateralListItemCopyWith<$Res>
    implements $TradeCollateralListItemCopyWith<$Res> {
  factory _$TradeCollateralListItemCopyWith(_TradeCollateralListItem value,
          $Res Function(_TradeCollateralListItem) _then) =
      __$TradeCollateralListItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? coinCode,
      String? tokenLogo,
      String? tokenName,
      String? tokenFullName,
      String? balance,
      String? balanceOfU,
      String? crossBalance,
      String? crossBalanceOfU,
      int? poolId,
      int? decimal,
      String? hairCut,
      String? balanceFreezeForCross,
      String? balanceFreezeForIsolated,
      String? price});
}

/// @nodoc
class __$TradeCollateralListItemCopyWithImpl<$Res>
    implements _$TradeCollateralListItemCopyWith<$Res> {
  __$TradeCollateralListItemCopyWithImpl(this._self, this._then);

  final _TradeCollateralListItem _self;
  final $Res Function(_TradeCollateralListItem) _then;

  /// Create a copy of TradeCollateralListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = freezed,
    Object? tokenLogo = freezed,
    Object? tokenName = freezed,
    Object? tokenFullName = freezed,
    Object? balance = freezed,
    Object? balanceOfU = freezed,
    Object? crossBalance = freezed,
    Object? crossBalanceOfU = freezed,
    Object? poolId = freezed,
    Object? decimal = freezed,
    Object? hairCut = freezed,
    Object? balanceFreezeForCross = freezed,
    Object? balanceFreezeForIsolated = freezed,
    Object? price = freezed,
  }) {
    return _then(_TradeCollateralListItem(
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenLogo: freezed == tokenLogo
          ? _self.tokenLogo
          : tokenLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenName: freezed == tokenName
          ? _self.tokenName
          : tokenName // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenFullName: freezed == tokenFullName
          ? _self.tokenFullName
          : tokenFullName // ignore: cast_nullable_to_non_nullable
              as String?,
      balance: freezed == balance
          ? _self.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceOfU: freezed == balanceOfU
          ? _self.balanceOfU
          : balanceOfU // ignore: cast_nullable_to_non_nullable
              as String?,
      crossBalance: freezed == crossBalance
          ? _self.crossBalance
          : crossBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      crossBalanceOfU: freezed == crossBalanceOfU
          ? _self.crossBalanceOfU
          : crossBalanceOfU // ignore: cast_nullable_to_non_nullable
              as String?,
      poolId: freezed == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int?,
      decimal: freezed == decimal
          ? _self.decimal
          : decimal // ignore: cast_nullable_to_non_nullable
              as int?,
      hairCut: freezed == hairCut
          ? _self.hairCut
          : hairCut // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceFreezeForCross: freezed == balanceFreezeForCross
          ? _self.balanceFreezeForCross
          : balanceFreezeForCross // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceFreezeForIsolated: freezed == balanceFreezeForIsolated
          ? _self.balanceFreezeForIsolated
          : balanceFreezeForIsolated // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$UserEnterOrderParams {
  String? get leverage;
  PositionMode? get positionMode;
  PositionType? get positionType;
  FeeMode? get feeMode;
  TradeCollateralListItem? get collateralCoin;
  OrderType? get orderType;
  OpenOrderType? get openOrderType;
  String? get limitOrderPrice;
  String? get collateralAmountOfU;
  TpSlType? get tpslType;
  String? get takeProfit;
  String? get stopLoss;
  String? get closePositionSize;

  /// Create a copy of UserEnterOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserEnterOrderParamsCopyWith<UserEnterOrderParams> get copyWith =>
      _$UserEnterOrderParamsCopyWithImpl<UserEnterOrderParams>(
          this as UserEnterOrderParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserEnterOrderParams &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.positionType, positionType) ||
                other.positionType == positionType) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.collateralCoin, collateralCoin) ||
                other.collateralCoin == collateralCoin) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.openOrderType, openOrderType) ||
                other.openOrderType == openOrderType) &&
            (identical(other.limitOrderPrice, limitOrderPrice) ||
                other.limitOrderPrice == limitOrderPrice) &&
            (identical(other.collateralAmountOfU, collateralAmountOfU) ||
                other.collateralAmountOfU == collateralAmountOfU) &&
            (identical(other.tpslType, tpslType) ||
                other.tpslType == tpslType) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss) &&
            (identical(other.closePositionSize, closePositionSize) ||
                other.closePositionSize == closePositionSize));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      leverage,
      positionMode,
      positionType,
      feeMode,
      collateralCoin,
      orderType,
      openOrderType,
      limitOrderPrice,
      collateralAmountOfU,
      tpslType,
      takeProfit,
      stopLoss,
      closePositionSize);

  @override
  String toString() {
    return 'UserEnterOrderParams(leverage: $leverage, positionMode: $positionMode, positionType: $positionType, feeMode: $feeMode, collateralCoin: $collateralCoin, orderType: $orderType, openOrderType: $openOrderType, limitOrderPrice: $limitOrderPrice, collateralAmountOfU: $collateralAmountOfU, tpslType: $tpslType, takeProfit: $takeProfit, stopLoss: $stopLoss, closePositionSize: $closePositionSize)';
  }
}

/// @nodoc
abstract mixin class $UserEnterOrderParamsCopyWith<$Res> {
  factory $UserEnterOrderParamsCopyWith(UserEnterOrderParams value,
          $Res Function(UserEnterOrderParams) _then) =
      _$UserEnterOrderParamsCopyWithImpl;
  @useResult
  $Res call(
      {String? leverage,
      PositionMode? positionMode,
      PositionType? positionType,
      FeeMode? feeMode,
      TradeCollateralListItem? collateralCoin,
      OrderType? orderType,
      OpenOrderType? openOrderType,
      String? limitOrderPrice,
      String? collateralAmountOfU,
      TpSlType? tpslType,
      String? takeProfit,
      String? stopLoss,
      String? closePositionSize});

  $TradeCollateralListItemCopyWith<$Res>? get collateralCoin;
}

/// @nodoc
class _$UserEnterOrderParamsCopyWithImpl<$Res>
    implements $UserEnterOrderParamsCopyWith<$Res> {
  _$UserEnterOrderParamsCopyWithImpl(this._self, this._then);

  final UserEnterOrderParams _self;
  final $Res Function(UserEnterOrderParams) _then;

  /// Create a copy of UserEnterOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leverage = freezed,
    Object? positionMode = freezed,
    Object? positionType = freezed,
    Object? feeMode = freezed,
    Object? collateralCoin = freezed,
    Object? orderType = freezed,
    Object? openOrderType = freezed,
    Object? limitOrderPrice = freezed,
    Object? collateralAmountOfU = freezed,
    Object? tpslType = freezed,
    Object? takeProfit = freezed,
    Object? stopLoss = freezed,
    Object? closePositionSize = freezed,
  }) {
    return _then(_self.copyWith(
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      positionMode: freezed == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as PositionMode?,
      positionType: freezed == positionType
          ? _self.positionType
          : positionType // ignore: cast_nullable_to_non_nullable
              as PositionType?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as FeeMode?,
      collateralCoin: freezed == collateralCoin
          ? _self.collateralCoin
          : collateralCoin // ignore: cast_nullable_to_non_nullable
              as TradeCollateralListItem?,
      orderType: freezed == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as OrderType?,
      openOrderType: freezed == openOrderType
          ? _self.openOrderType
          : openOrderType // ignore: cast_nullable_to_non_nullable
              as OpenOrderType?,
      limitOrderPrice: freezed == limitOrderPrice
          ? _self.limitOrderPrice
          : limitOrderPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      collateralAmountOfU: freezed == collateralAmountOfU
          ? _self.collateralAmountOfU
          : collateralAmountOfU // ignore: cast_nullable_to_non_nullable
              as String?,
      tpslType: freezed == tpslType
          ? _self.tpslType
          : tpslType // ignore: cast_nullable_to_non_nullable
              as TpSlType?,
      takeProfit: freezed == takeProfit
          ? _self.takeProfit
          : takeProfit // ignore: cast_nullable_to_non_nullable
              as String?,
      stopLoss: freezed == stopLoss
          ? _self.stopLoss
          : stopLoss // ignore: cast_nullable_to_non_nullable
              as String?,
      closePositionSize: freezed == closePositionSize
          ? _self.closePositionSize
          : closePositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of UserEnterOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradeCollateralListItemCopyWith<$Res>? get collateralCoin {
    if (_self.collateralCoin == null) {
      return null;
    }

    return $TradeCollateralListItemCopyWith<$Res>(_self.collateralCoin!,
        (value) {
      return _then(_self.copyWith(collateralCoin: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UserEnterOrderParams].
extension UserEnterOrderParamsPatterns on UserEnterOrderParams {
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
    TResult Function(_UserEnterOrderParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserEnterOrderParams() when $default != null:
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
    TResult Function(_UserEnterOrderParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterOrderParams():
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
    TResult? Function(_UserEnterOrderParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterOrderParams() when $default != null:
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
            String? leverage,
            PositionMode? positionMode,
            PositionType? positionType,
            FeeMode? feeMode,
            TradeCollateralListItem? collateralCoin,
            OrderType? orderType,
            OpenOrderType? openOrderType,
            String? limitOrderPrice,
            String? collateralAmountOfU,
            TpSlType? tpslType,
            String? takeProfit,
            String? stopLoss,
            String? closePositionSize)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserEnterOrderParams() when $default != null:
        return $default(
            _that.leverage,
            _that.positionMode,
            _that.positionType,
            _that.feeMode,
            _that.collateralCoin,
            _that.orderType,
            _that.openOrderType,
            _that.limitOrderPrice,
            _that.collateralAmountOfU,
            _that.tpslType,
            _that.takeProfit,
            _that.stopLoss,
            _that.closePositionSize);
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
            String? leverage,
            PositionMode? positionMode,
            PositionType? positionType,
            FeeMode? feeMode,
            TradeCollateralListItem? collateralCoin,
            OrderType? orderType,
            OpenOrderType? openOrderType,
            String? limitOrderPrice,
            String? collateralAmountOfU,
            TpSlType? tpslType,
            String? takeProfit,
            String? stopLoss,
            String? closePositionSize)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterOrderParams():
        return $default(
            _that.leverage,
            _that.positionMode,
            _that.positionType,
            _that.feeMode,
            _that.collateralCoin,
            _that.orderType,
            _that.openOrderType,
            _that.limitOrderPrice,
            _that.collateralAmountOfU,
            _that.tpslType,
            _that.takeProfit,
            _that.stopLoss,
            _that.closePositionSize);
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
            String? leverage,
            PositionMode? positionMode,
            PositionType? positionType,
            FeeMode? feeMode,
            TradeCollateralListItem? collateralCoin,
            OrderType? orderType,
            OpenOrderType? openOrderType,
            String? limitOrderPrice,
            String? collateralAmountOfU,
            TpSlType? tpslType,
            String? takeProfit,
            String? stopLoss,
            String? closePositionSize)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterOrderParams() when $default != null:
        return $default(
            _that.leverage,
            _that.positionMode,
            _that.positionType,
            _that.feeMode,
            _that.collateralCoin,
            _that.orderType,
            _that.openOrderType,
            _that.limitOrderPrice,
            _that.collateralAmountOfU,
            _that.tpslType,
            _that.takeProfit,
            _that.stopLoss,
            _that.closePositionSize);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UserEnterOrderParams implements UserEnterOrderParams {
  const _UserEnterOrderParams(
      {this.leverage,
      this.positionMode,
      this.positionType,
      this.feeMode,
      this.collateralCoin,
      this.orderType,
      this.openOrderType,
      this.limitOrderPrice,
      this.collateralAmountOfU,
      this.tpslType,
      this.takeProfit,
      this.stopLoss,
      this.closePositionSize});

  @override
  final String? leverage;
  @override
  final PositionMode? positionMode;
  @override
  final PositionType? positionType;
  @override
  final FeeMode? feeMode;
  @override
  final TradeCollateralListItem? collateralCoin;
  @override
  final OrderType? orderType;
  @override
  final OpenOrderType? openOrderType;
  @override
  final String? limitOrderPrice;
  @override
  final String? collateralAmountOfU;
  @override
  final TpSlType? tpslType;
  @override
  final String? takeProfit;
  @override
  final String? stopLoss;
  @override
  final String? closePositionSize;

  /// Create a copy of UserEnterOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserEnterOrderParamsCopyWith<_UserEnterOrderParams> get copyWith =>
      __$UserEnterOrderParamsCopyWithImpl<_UserEnterOrderParams>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserEnterOrderParams &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.positionType, positionType) ||
                other.positionType == positionType) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.collateralCoin, collateralCoin) ||
                other.collateralCoin == collateralCoin) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.openOrderType, openOrderType) ||
                other.openOrderType == openOrderType) &&
            (identical(other.limitOrderPrice, limitOrderPrice) ||
                other.limitOrderPrice == limitOrderPrice) &&
            (identical(other.collateralAmountOfU, collateralAmountOfU) ||
                other.collateralAmountOfU == collateralAmountOfU) &&
            (identical(other.tpslType, tpslType) ||
                other.tpslType == tpslType) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss) &&
            (identical(other.closePositionSize, closePositionSize) ||
                other.closePositionSize == closePositionSize));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      leverage,
      positionMode,
      positionType,
      feeMode,
      collateralCoin,
      orderType,
      openOrderType,
      limitOrderPrice,
      collateralAmountOfU,
      tpslType,
      takeProfit,
      stopLoss,
      closePositionSize);

  @override
  String toString() {
    return 'UserEnterOrderParams(leverage: $leverage, positionMode: $positionMode, positionType: $positionType, feeMode: $feeMode, collateralCoin: $collateralCoin, orderType: $orderType, openOrderType: $openOrderType, limitOrderPrice: $limitOrderPrice, collateralAmountOfU: $collateralAmountOfU, tpslType: $tpslType, takeProfit: $takeProfit, stopLoss: $stopLoss, closePositionSize: $closePositionSize)';
  }
}

/// @nodoc
abstract mixin class _$UserEnterOrderParamsCopyWith<$Res>
    implements $UserEnterOrderParamsCopyWith<$Res> {
  factory _$UserEnterOrderParamsCopyWith(_UserEnterOrderParams value,
          $Res Function(_UserEnterOrderParams) _then) =
      __$UserEnterOrderParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? leverage,
      PositionMode? positionMode,
      PositionType? positionType,
      FeeMode? feeMode,
      TradeCollateralListItem? collateralCoin,
      OrderType? orderType,
      OpenOrderType? openOrderType,
      String? limitOrderPrice,
      String? collateralAmountOfU,
      TpSlType? tpslType,
      String? takeProfit,
      String? stopLoss,
      String? closePositionSize});

  @override
  $TradeCollateralListItemCopyWith<$Res>? get collateralCoin;
}

/// @nodoc
class __$UserEnterOrderParamsCopyWithImpl<$Res>
    implements _$UserEnterOrderParamsCopyWith<$Res> {
  __$UserEnterOrderParamsCopyWithImpl(this._self, this._then);

  final _UserEnterOrderParams _self;
  final $Res Function(_UserEnterOrderParams) _then;

  /// Create a copy of UserEnterOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? leverage = freezed,
    Object? positionMode = freezed,
    Object? positionType = freezed,
    Object? feeMode = freezed,
    Object? collateralCoin = freezed,
    Object? orderType = freezed,
    Object? openOrderType = freezed,
    Object? limitOrderPrice = freezed,
    Object? collateralAmountOfU = freezed,
    Object? tpslType = freezed,
    Object? takeProfit = freezed,
    Object? stopLoss = freezed,
    Object? closePositionSize = freezed,
  }) {
    return _then(_UserEnterOrderParams(
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      positionMode: freezed == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as PositionMode?,
      positionType: freezed == positionType
          ? _self.positionType
          : positionType // ignore: cast_nullable_to_non_nullable
              as PositionType?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as FeeMode?,
      collateralCoin: freezed == collateralCoin
          ? _self.collateralCoin
          : collateralCoin // ignore: cast_nullable_to_non_nullable
              as TradeCollateralListItem?,
      orderType: freezed == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as OrderType?,
      openOrderType: freezed == openOrderType
          ? _self.openOrderType
          : openOrderType // ignore: cast_nullable_to_non_nullable
              as OpenOrderType?,
      limitOrderPrice: freezed == limitOrderPrice
          ? _self.limitOrderPrice
          : limitOrderPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      collateralAmountOfU: freezed == collateralAmountOfU
          ? _self.collateralAmountOfU
          : collateralAmountOfU // ignore: cast_nullable_to_non_nullable
              as String?,
      tpslType: freezed == tpslType
          ? _self.tpslType
          : tpslType // ignore: cast_nullable_to_non_nullable
              as TpSlType?,
      takeProfit: freezed == takeProfit
          ? _self.takeProfit
          : takeProfit // ignore: cast_nullable_to_non_nullable
              as String?,
      stopLoss: freezed == stopLoss
          ? _self.stopLoss
          : stopLoss // ignore: cast_nullable_to_non_nullable
              as String?,
      closePositionSize: freezed == closePositionSize
          ? _self.closePositionSize
          : closePositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of UserEnterOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradeCollateralListItemCopyWith<$Res>? get collateralCoin {
    if (_self.collateralCoin == null) {
      return null;
    }

    return $TradeCollateralListItemCopyWith<$Res>(_self.collateralCoin!,
        (value) {
      return _then(_self.copyWith(collateralCoin: value));
    });
  }
}

/// @nodoc
mixin _$CalculatedOrderParams {
  CalculatedOpenOrderParams? get openOrderParams;
  CalculatedCloseOrderParams? get closeOrderParams;

  /// Create a copy of CalculatedOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CalculatedOrderParamsCopyWith<CalculatedOrderParams> get copyWith =>
      _$CalculatedOrderParamsCopyWithImpl<CalculatedOrderParams>(
          this as CalculatedOrderParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CalculatedOrderParams &&
            (identical(other.openOrderParams, openOrderParams) ||
                other.openOrderParams == openOrderParams) &&
            (identical(other.closeOrderParams, closeOrderParams) ||
                other.closeOrderParams == closeOrderParams));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, openOrderParams, closeOrderParams);

  @override
  String toString() {
    return 'CalculatedOrderParams(openOrderParams: $openOrderParams, closeOrderParams: $closeOrderParams)';
  }
}

/// @nodoc
abstract mixin class $CalculatedOrderParamsCopyWith<$Res> {
  factory $CalculatedOrderParamsCopyWith(CalculatedOrderParams value,
          $Res Function(CalculatedOrderParams) _then) =
      _$CalculatedOrderParamsCopyWithImpl;
  @useResult
  $Res call(
      {CalculatedOpenOrderParams? openOrderParams,
      CalculatedCloseOrderParams? closeOrderParams});

  $CalculatedOpenOrderParamsCopyWith<$Res>? get openOrderParams;
  $CalculatedCloseOrderParamsCopyWith<$Res>? get closeOrderParams;
}

/// @nodoc
class _$CalculatedOrderParamsCopyWithImpl<$Res>
    implements $CalculatedOrderParamsCopyWith<$Res> {
  _$CalculatedOrderParamsCopyWithImpl(this._self, this._then);

  final CalculatedOrderParams _self;
  final $Res Function(CalculatedOrderParams) _then;

  /// Create a copy of CalculatedOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? openOrderParams = freezed,
    Object? closeOrderParams = freezed,
  }) {
    return _then(_self.copyWith(
      openOrderParams: freezed == openOrderParams
          ? _self.openOrderParams
          : openOrderParams // ignore: cast_nullable_to_non_nullable
              as CalculatedOpenOrderParams?,
      closeOrderParams: freezed == closeOrderParams
          ? _self.closeOrderParams
          : closeOrderParams // ignore: cast_nullable_to_non_nullable
              as CalculatedCloseOrderParams?,
    ));
  }

  /// Create a copy of CalculatedOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedOpenOrderParamsCopyWith<$Res>? get openOrderParams {
    if (_self.openOrderParams == null) {
      return null;
    }

    return $CalculatedOpenOrderParamsCopyWith<$Res>(_self.openOrderParams!,
        (value) {
      return _then(_self.copyWith(openOrderParams: value));
    });
  }

  /// Create a copy of CalculatedOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedCloseOrderParamsCopyWith<$Res>? get closeOrderParams {
    if (_self.closeOrderParams == null) {
      return null;
    }

    return $CalculatedCloseOrderParamsCopyWith<$Res>(_self.closeOrderParams!,
        (value) {
      return _then(_self.copyWith(closeOrderParams: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CalculatedOrderParams].
extension CalculatedOrderParamsPatterns on CalculatedOrderParams {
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
    TResult Function(_CalculatedOrderParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedOrderParams() when $default != null:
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
    TResult Function(_CalculatedOrderParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOrderParams():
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
    TResult? Function(_CalculatedOrderParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOrderParams() when $default != null:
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
    TResult Function(CalculatedOpenOrderParams? openOrderParams,
            CalculatedCloseOrderParams? closeOrderParams)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedOrderParams() when $default != null:
        return $default(_that.openOrderParams, _that.closeOrderParams);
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
    TResult Function(CalculatedOpenOrderParams? openOrderParams,
            CalculatedCloseOrderParams? closeOrderParams)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOrderParams():
        return $default(_that.openOrderParams, _that.closeOrderParams);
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
    TResult? Function(CalculatedOpenOrderParams? openOrderParams,
            CalculatedCloseOrderParams? closeOrderParams)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOrderParams() when $default != null:
        return $default(_that.openOrderParams, _that.closeOrderParams);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CalculatedOrderParams implements CalculatedOrderParams {
  const _CalculatedOrderParams({this.openOrderParams, this.closeOrderParams});

  @override
  final CalculatedOpenOrderParams? openOrderParams;
  @override
  final CalculatedCloseOrderParams? closeOrderParams;

  /// Create a copy of CalculatedOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CalculatedOrderParamsCopyWith<_CalculatedOrderParams> get copyWith =>
      __$CalculatedOrderParamsCopyWithImpl<_CalculatedOrderParams>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CalculatedOrderParams &&
            (identical(other.openOrderParams, openOrderParams) ||
                other.openOrderParams == openOrderParams) &&
            (identical(other.closeOrderParams, closeOrderParams) ||
                other.closeOrderParams == closeOrderParams));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, openOrderParams, closeOrderParams);

  @override
  String toString() {
    return 'CalculatedOrderParams(openOrderParams: $openOrderParams, closeOrderParams: $closeOrderParams)';
  }
}

/// @nodoc
abstract mixin class _$CalculatedOrderParamsCopyWith<$Res>
    implements $CalculatedOrderParamsCopyWith<$Res> {
  factory _$CalculatedOrderParamsCopyWith(_CalculatedOrderParams value,
          $Res Function(_CalculatedOrderParams) _then) =
      __$CalculatedOrderParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {CalculatedOpenOrderParams? openOrderParams,
      CalculatedCloseOrderParams? closeOrderParams});

  @override
  $CalculatedOpenOrderParamsCopyWith<$Res>? get openOrderParams;
  @override
  $CalculatedCloseOrderParamsCopyWith<$Res>? get closeOrderParams;
}

/// @nodoc
class __$CalculatedOrderParamsCopyWithImpl<$Res>
    implements _$CalculatedOrderParamsCopyWith<$Res> {
  __$CalculatedOrderParamsCopyWithImpl(this._self, this._then);

  final _CalculatedOrderParams _self;
  final $Res Function(_CalculatedOrderParams) _then;

  /// Create a copy of CalculatedOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderParams = freezed,
    Object? closeOrderParams = freezed,
  }) {
    return _then(_CalculatedOrderParams(
      openOrderParams: freezed == openOrderParams
          ? _self.openOrderParams
          : openOrderParams // ignore: cast_nullable_to_non_nullable
              as CalculatedOpenOrderParams?,
      closeOrderParams: freezed == closeOrderParams
          ? _self.closeOrderParams
          : closeOrderParams // ignore: cast_nullable_to_non_nullable
              as CalculatedCloseOrderParams?,
    ));
  }

  /// Create a copy of CalculatedOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedOpenOrderParamsCopyWith<$Res>? get openOrderParams {
    if (_self.openOrderParams == null) {
      return null;
    }

    return $CalculatedOpenOrderParamsCopyWith<$Res>(_self.openOrderParams!,
        (value) {
      return _then(_self.copyWith(openOrderParams: value));
    });
  }

  /// Create a copy of CalculatedOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedCloseOrderParamsCopyWith<$Res>? get closeOrderParams {
    if (_self.closeOrderParams == null) {
      return null;
    }

    return $CalculatedCloseOrderParamsCopyWith<$Res>(_self.closeOrderParams!,
        (value) {
      return _then(_self.copyWith(closeOrderParams: value));
    });
  }
}

/// @nodoc
mixin _$CalculatedCloseOrderParams {
  String? get longPositionSize; // 多仓位大小
  String? get shortPositionSize; // 空仓位大小
  bool? get hasLongPosition;
  bool? get hasShortPosition;
  bool? get needShowClosePositionSeekBar;
  String? get canCloseMaxPositionSize;
  PositionItem? get currentSelectedShortPositionItem;
  PositionItem? get currentSelectedLongPositionItem;

  /// Create a copy of CalculatedCloseOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CalculatedCloseOrderParamsCopyWith<CalculatedCloseOrderParams>
      get copyWith =>
          _$CalculatedCloseOrderParamsCopyWithImpl<CalculatedCloseOrderParams>(
              this as CalculatedCloseOrderParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CalculatedCloseOrderParams &&
            (identical(other.longPositionSize, longPositionSize) ||
                other.longPositionSize == longPositionSize) &&
            (identical(other.shortPositionSize, shortPositionSize) ||
                other.shortPositionSize == shortPositionSize) &&
            (identical(other.hasLongPosition, hasLongPosition) ||
                other.hasLongPosition == hasLongPosition) &&
            (identical(other.hasShortPosition, hasShortPosition) ||
                other.hasShortPosition == hasShortPosition) &&
            (identical(other.needShowClosePositionSeekBar,
                    needShowClosePositionSeekBar) ||
                other.needShowClosePositionSeekBar ==
                    needShowClosePositionSeekBar) &&
            (identical(
                    other.canCloseMaxPositionSize, canCloseMaxPositionSize) ||
                other.canCloseMaxPositionSize == canCloseMaxPositionSize) &&
            (identical(other.currentSelectedShortPositionItem,
                    currentSelectedShortPositionItem) ||
                other.currentSelectedShortPositionItem ==
                    currentSelectedShortPositionItem) &&
            (identical(other.currentSelectedLongPositionItem,
                    currentSelectedLongPositionItem) ||
                other.currentSelectedLongPositionItem ==
                    currentSelectedLongPositionItem));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      longPositionSize,
      shortPositionSize,
      hasLongPosition,
      hasShortPosition,
      needShowClosePositionSeekBar,
      canCloseMaxPositionSize,
      currentSelectedShortPositionItem,
      currentSelectedLongPositionItem);

  @override
  String toString() {
    return 'CalculatedCloseOrderParams(longPositionSize: $longPositionSize, shortPositionSize: $shortPositionSize, hasLongPosition: $hasLongPosition, hasShortPosition: $hasShortPosition, needShowClosePositionSeekBar: $needShowClosePositionSeekBar, canCloseMaxPositionSize: $canCloseMaxPositionSize, currentSelectedShortPositionItem: $currentSelectedShortPositionItem, currentSelectedLongPositionItem: $currentSelectedLongPositionItem)';
  }
}

/// @nodoc
abstract mixin class $CalculatedCloseOrderParamsCopyWith<$Res> {
  factory $CalculatedCloseOrderParamsCopyWith(CalculatedCloseOrderParams value,
          $Res Function(CalculatedCloseOrderParams) _then) =
      _$CalculatedCloseOrderParamsCopyWithImpl;
  @useResult
  $Res call(
      {String? longPositionSize,
      String? shortPositionSize,
      bool? hasLongPosition,
      bool? hasShortPosition,
      bool? needShowClosePositionSeekBar,
      String? canCloseMaxPositionSize,
      PositionItem? currentSelectedShortPositionItem,
      PositionItem? currentSelectedLongPositionItem});

  $PositionItemCopyWith<$Res>? get currentSelectedShortPositionItem;
  $PositionItemCopyWith<$Res>? get currentSelectedLongPositionItem;
}

/// @nodoc
class _$CalculatedCloseOrderParamsCopyWithImpl<$Res>
    implements $CalculatedCloseOrderParamsCopyWith<$Res> {
  _$CalculatedCloseOrderParamsCopyWithImpl(this._self, this._then);

  final CalculatedCloseOrderParams _self;
  final $Res Function(CalculatedCloseOrderParams) _then;

  /// Create a copy of CalculatedCloseOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? longPositionSize = freezed,
    Object? shortPositionSize = freezed,
    Object? hasLongPosition = freezed,
    Object? hasShortPosition = freezed,
    Object? needShowClosePositionSeekBar = freezed,
    Object? canCloseMaxPositionSize = freezed,
    Object? currentSelectedShortPositionItem = freezed,
    Object? currentSelectedLongPositionItem = freezed,
  }) {
    return _then(_self.copyWith(
      longPositionSize: freezed == longPositionSize
          ? _self.longPositionSize
          : longPositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
      shortPositionSize: freezed == shortPositionSize
          ? _self.shortPositionSize
          : shortPositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
      hasLongPosition: freezed == hasLongPosition
          ? _self.hasLongPosition
          : hasLongPosition // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasShortPosition: freezed == hasShortPosition
          ? _self.hasShortPosition
          : hasShortPosition // ignore: cast_nullable_to_non_nullable
              as bool?,
      needShowClosePositionSeekBar: freezed == needShowClosePositionSeekBar
          ? _self.needShowClosePositionSeekBar
          : needShowClosePositionSeekBar // ignore: cast_nullable_to_non_nullable
              as bool?,
      canCloseMaxPositionSize: freezed == canCloseMaxPositionSize
          ? _self.canCloseMaxPositionSize
          : canCloseMaxPositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
      currentSelectedShortPositionItem: freezed ==
              currentSelectedShortPositionItem
          ? _self.currentSelectedShortPositionItem
          : currentSelectedShortPositionItem // ignore: cast_nullable_to_non_nullable
              as PositionItem?,
      currentSelectedLongPositionItem: freezed ==
              currentSelectedLongPositionItem
          ? _self.currentSelectedLongPositionItem
          : currentSelectedLongPositionItem // ignore: cast_nullable_to_non_nullable
              as PositionItem?,
    ));
  }

  /// Create a copy of CalculatedCloseOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res>? get currentSelectedShortPositionItem {
    if (_self.currentSelectedShortPositionItem == null) {
      return null;
    }

    return $PositionItemCopyWith<$Res>(_self.currentSelectedShortPositionItem!,
        (value) {
      return _then(_self.copyWith(currentSelectedShortPositionItem: value));
    });
  }

  /// Create a copy of CalculatedCloseOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res>? get currentSelectedLongPositionItem {
    if (_self.currentSelectedLongPositionItem == null) {
      return null;
    }

    return $PositionItemCopyWith<$Res>(_self.currentSelectedLongPositionItem!,
        (value) {
      return _then(_self.copyWith(currentSelectedLongPositionItem: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CalculatedCloseOrderParams].
extension CalculatedCloseOrderParamsPatterns on CalculatedCloseOrderParams {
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
    TResult Function(_CalculatedCloseOrderParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedCloseOrderParams() when $default != null:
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
    TResult Function(_CalculatedCloseOrderParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedCloseOrderParams():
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
    TResult? Function(_CalculatedCloseOrderParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedCloseOrderParams() when $default != null:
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
            String? longPositionSize,
            String? shortPositionSize,
            bool? hasLongPosition,
            bool? hasShortPosition,
            bool? needShowClosePositionSeekBar,
            String? canCloseMaxPositionSize,
            PositionItem? currentSelectedShortPositionItem,
            PositionItem? currentSelectedLongPositionItem)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedCloseOrderParams() when $default != null:
        return $default(
            _that.longPositionSize,
            _that.shortPositionSize,
            _that.hasLongPosition,
            _that.hasShortPosition,
            _that.needShowClosePositionSeekBar,
            _that.canCloseMaxPositionSize,
            _that.currentSelectedShortPositionItem,
            _that.currentSelectedLongPositionItem);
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
            String? longPositionSize,
            String? shortPositionSize,
            bool? hasLongPosition,
            bool? hasShortPosition,
            bool? needShowClosePositionSeekBar,
            String? canCloseMaxPositionSize,
            PositionItem? currentSelectedShortPositionItem,
            PositionItem? currentSelectedLongPositionItem)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedCloseOrderParams():
        return $default(
            _that.longPositionSize,
            _that.shortPositionSize,
            _that.hasLongPosition,
            _that.hasShortPosition,
            _that.needShowClosePositionSeekBar,
            _that.canCloseMaxPositionSize,
            _that.currentSelectedShortPositionItem,
            _that.currentSelectedLongPositionItem);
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
            String? longPositionSize,
            String? shortPositionSize,
            bool? hasLongPosition,
            bool? hasShortPosition,
            bool? needShowClosePositionSeekBar,
            String? canCloseMaxPositionSize,
            PositionItem? currentSelectedShortPositionItem,
            PositionItem? currentSelectedLongPositionItem)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedCloseOrderParams() when $default != null:
        return $default(
            _that.longPositionSize,
            _that.shortPositionSize,
            _that.hasLongPosition,
            _that.hasShortPosition,
            _that.needShowClosePositionSeekBar,
            _that.canCloseMaxPositionSize,
            _that.currentSelectedShortPositionItem,
            _that.currentSelectedLongPositionItem);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CalculatedCloseOrderParams implements CalculatedCloseOrderParams {
  const _CalculatedCloseOrderParams(
      {this.longPositionSize,
      this.shortPositionSize,
      this.hasLongPosition,
      this.hasShortPosition,
      this.needShowClosePositionSeekBar,
      this.canCloseMaxPositionSize,
      this.currentSelectedShortPositionItem,
      this.currentSelectedLongPositionItem});

  @override
  final String? longPositionSize;
// 多仓位大小
  @override
  final String? shortPositionSize;
// 空仓位大小
  @override
  final bool? hasLongPosition;
  @override
  final bool? hasShortPosition;
  @override
  final bool? needShowClosePositionSeekBar;
  @override
  final String? canCloseMaxPositionSize;
  @override
  final PositionItem? currentSelectedShortPositionItem;
  @override
  final PositionItem? currentSelectedLongPositionItem;

  /// Create a copy of CalculatedCloseOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CalculatedCloseOrderParamsCopyWith<_CalculatedCloseOrderParams>
      get copyWith => __$CalculatedCloseOrderParamsCopyWithImpl<
          _CalculatedCloseOrderParams>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CalculatedCloseOrderParams &&
            (identical(other.longPositionSize, longPositionSize) ||
                other.longPositionSize == longPositionSize) &&
            (identical(other.shortPositionSize, shortPositionSize) ||
                other.shortPositionSize == shortPositionSize) &&
            (identical(other.hasLongPosition, hasLongPosition) ||
                other.hasLongPosition == hasLongPosition) &&
            (identical(other.hasShortPosition, hasShortPosition) ||
                other.hasShortPosition == hasShortPosition) &&
            (identical(other.needShowClosePositionSeekBar,
                    needShowClosePositionSeekBar) ||
                other.needShowClosePositionSeekBar ==
                    needShowClosePositionSeekBar) &&
            (identical(
                    other.canCloseMaxPositionSize, canCloseMaxPositionSize) ||
                other.canCloseMaxPositionSize == canCloseMaxPositionSize) &&
            (identical(other.currentSelectedShortPositionItem,
                    currentSelectedShortPositionItem) ||
                other.currentSelectedShortPositionItem ==
                    currentSelectedShortPositionItem) &&
            (identical(other.currentSelectedLongPositionItem,
                    currentSelectedLongPositionItem) ||
                other.currentSelectedLongPositionItem ==
                    currentSelectedLongPositionItem));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      longPositionSize,
      shortPositionSize,
      hasLongPosition,
      hasShortPosition,
      needShowClosePositionSeekBar,
      canCloseMaxPositionSize,
      currentSelectedShortPositionItem,
      currentSelectedLongPositionItem);

  @override
  String toString() {
    return 'CalculatedCloseOrderParams(longPositionSize: $longPositionSize, shortPositionSize: $shortPositionSize, hasLongPosition: $hasLongPosition, hasShortPosition: $hasShortPosition, needShowClosePositionSeekBar: $needShowClosePositionSeekBar, canCloseMaxPositionSize: $canCloseMaxPositionSize, currentSelectedShortPositionItem: $currentSelectedShortPositionItem, currentSelectedLongPositionItem: $currentSelectedLongPositionItem)';
  }
}

/// @nodoc
abstract mixin class _$CalculatedCloseOrderParamsCopyWith<$Res>
    implements $CalculatedCloseOrderParamsCopyWith<$Res> {
  factory _$CalculatedCloseOrderParamsCopyWith(
          _CalculatedCloseOrderParams value,
          $Res Function(_CalculatedCloseOrderParams) _then) =
      __$CalculatedCloseOrderParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? longPositionSize,
      String? shortPositionSize,
      bool? hasLongPosition,
      bool? hasShortPosition,
      bool? needShowClosePositionSeekBar,
      String? canCloseMaxPositionSize,
      PositionItem? currentSelectedShortPositionItem,
      PositionItem? currentSelectedLongPositionItem});

  @override
  $PositionItemCopyWith<$Res>? get currentSelectedShortPositionItem;
  @override
  $PositionItemCopyWith<$Res>? get currentSelectedLongPositionItem;
}

/// @nodoc
class __$CalculatedCloseOrderParamsCopyWithImpl<$Res>
    implements _$CalculatedCloseOrderParamsCopyWith<$Res> {
  __$CalculatedCloseOrderParamsCopyWithImpl(this._self, this._then);

  final _CalculatedCloseOrderParams _self;
  final $Res Function(_CalculatedCloseOrderParams) _then;

  /// Create a copy of CalculatedCloseOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? longPositionSize = freezed,
    Object? shortPositionSize = freezed,
    Object? hasLongPosition = freezed,
    Object? hasShortPosition = freezed,
    Object? needShowClosePositionSeekBar = freezed,
    Object? canCloseMaxPositionSize = freezed,
    Object? currentSelectedShortPositionItem = freezed,
    Object? currentSelectedLongPositionItem = freezed,
  }) {
    return _then(_CalculatedCloseOrderParams(
      longPositionSize: freezed == longPositionSize
          ? _self.longPositionSize
          : longPositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
      shortPositionSize: freezed == shortPositionSize
          ? _self.shortPositionSize
          : shortPositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
      hasLongPosition: freezed == hasLongPosition
          ? _self.hasLongPosition
          : hasLongPosition // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasShortPosition: freezed == hasShortPosition
          ? _self.hasShortPosition
          : hasShortPosition // ignore: cast_nullable_to_non_nullable
              as bool?,
      needShowClosePositionSeekBar: freezed == needShowClosePositionSeekBar
          ? _self.needShowClosePositionSeekBar
          : needShowClosePositionSeekBar // ignore: cast_nullable_to_non_nullable
              as bool?,
      canCloseMaxPositionSize: freezed == canCloseMaxPositionSize
          ? _self.canCloseMaxPositionSize
          : canCloseMaxPositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
      currentSelectedShortPositionItem: freezed ==
              currentSelectedShortPositionItem
          ? _self.currentSelectedShortPositionItem
          : currentSelectedShortPositionItem // ignore: cast_nullable_to_non_nullable
              as PositionItem?,
      currentSelectedLongPositionItem: freezed ==
              currentSelectedLongPositionItem
          ? _self.currentSelectedLongPositionItem
          : currentSelectedLongPositionItem // ignore: cast_nullable_to_non_nullable
              as PositionItem?,
    ));
  }

  /// Create a copy of CalculatedCloseOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res>? get currentSelectedShortPositionItem {
    if (_self.currentSelectedShortPositionItem == null) {
      return null;
    }

    return $PositionItemCopyWith<$Res>(_self.currentSelectedShortPositionItem!,
        (value) {
      return _then(_self.copyWith(currentSelectedShortPositionItem: value));
    });
  }

  /// Create a copy of CalculatedCloseOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res>? get currentSelectedLongPositionItem {
    if (_self.currentSelectedLongPositionItem == null) {
      return null;
    }

    return $PositionItemCopyWith<$Res>(_self.currentSelectedLongPositionItem!,
        (value) {
      return _then(_self.copyWith(currentSelectedLongPositionItem: value));
    });
  }
}

/// @nodoc
mixin _$CalculatedOpenOrderParams {
  String? get positionSize; // 仓位大小
  String? get liqPrice; // 强平价格
  TpslByPrice? get tpslByPrice; // 用 Price 模式计算止盈金额和止损金额
  TpslByPnl? get tpslByPnl;

  /// Create a copy of CalculatedOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CalculatedOpenOrderParamsCopyWith<CalculatedOpenOrderParams> get copyWith =>
      _$CalculatedOpenOrderParamsCopyWithImpl<CalculatedOpenOrderParams>(
          this as CalculatedOpenOrderParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CalculatedOpenOrderParams &&
            (identical(other.positionSize, positionSize) ||
                other.positionSize == positionSize) &&
            (identical(other.liqPrice, liqPrice) ||
                other.liqPrice == liqPrice) &&
            (identical(other.tpslByPrice, tpslByPrice) ||
                other.tpslByPrice == tpslByPrice) &&
            (identical(other.tpslByPnl, tpslByPnl) ||
                other.tpslByPnl == tpslByPnl));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, positionSize, liqPrice, tpslByPrice, tpslByPnl);

  @override
  String toString() {
    return 'CalculatedOpenOrderParams(positionSize: $positionSize, liqPrice: $liqPrice, tpslByPrice: $tpslByPrice, tpslByPnl: $tpslByPnl)';
  }
}

/// @nodoc
abstract mixin class $CalculatedOpenOrderParamsCopyWith<$Res> {
  factory $CalculatedOpenOrderParamsCopyWith(CalculatedOpenOrderParams value,
          $Res Function(CalculatedOpenOrderParams) _then) =
      _$CalculatedOpenOrderParamsCopyWithImpl;
  @useResult
  $Res call(
      {String? positionSize,
      String? liqPrice,
      TpslByPrice? tpslByPrice,
      TpslByPnl? tpslByPnl});

  $TpslByPriceCopyWith<$Res>? get tpslByPrice;
  $TpslByPnlCopyWith<$Res>? get tpslByPnl;
}

/// @nodoc
class _$CalculatedOpenOrderParamsCopyWithImpl<$Res>
    implements $CalculatedOpenOrderParamsCopyWith<$Res> {
  _$CalculatedOpenOrderParamsCopyWithImpl(this._self, this._then);

  final CalculatedOpenOrderParams _self;
  final $Res Function(CalculatedOpenOrderParams) _then;

  /// Create a copy of CalculatedOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? positionSize = freezed,
    Object? liqPrice = freezed,
    Object? tpslByPrice = freezed,
    Object? tpslByPnl = freezed,
  }) {
    return _then(_self.copyWith(
      positionSize: freezed == positionSize
          ? _self.positionSize
          : positionSize // ignore: cast_nullable_to_non_nullable
              as String?,
      liqPrice: freezed == liqPrice
          ? _self.liqPrice
          : liqPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      tpslByPrice: freezed == tpslByPrice
          ? _self.tpslByPrice
          : tpslByPrice // ignore: cast_nullable_to_non_nullable
              as TpslByPrice?,
      tpslByPnl: freezed == tpslByPnl
          ? _self.tpslByPnl
          : tpslByPnl // ignore: cast_nullable_to_non_nullable
              as TpslByPnl?,
    ));
  }

  /// Create a copy of CalculatedOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TpslByPriceCopyWith<$Res>? get tpslByPrice {
    if (_self.tpslByPrice == null) {
      return null;
    }

    return $TpslByPriceCopyWith<$Res>(_self.tpslByPrice!, (value) {
      return _then(_self.copyWith(tpslByPrice: value));
    });
  }

  /// Create a copy of CalculatedOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TpslByPnlCopyWith<$Res>? get tpslByPnl {
    if (_self.tpslByPnl == null) {
      return null;
    }

    return $TpslByPnlCopyWith<$Res>(_self.tpslByPnl!, (value) {
      return _then(_self.copyWith(tpslByPnl: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CalculatedOpenOrderParams].
extension CalculatedOpenOrderParamsPatterns on CalculatedOpenOrderParams {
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
    TResult Function(_CalculatedOpenOrderParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams() when $default != null:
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
    TResult Function(_CalculatedOpenOrderParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams():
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
    TResult? Function(_CalculatedOpenOrderParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams() when $default != null:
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
    TResult Function(String? positionSize, String? liqPrice,
            TpslByPrice? tpslByPrice, TpslByPnl? tpslByPnl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams() when $default != null:
        return $default(_that.positionSize, _that.liqPrice, _that.tpslByPrice,
            _that.tpslByPnl);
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
    TResult Function(String? positionSize, String? liqPrice,
            TpslByPrice? tpslByPrice, TpslByPnl? tpslByPnl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams():
        return $default(_that.positionSize, _that.liqPrice, _that.tpslByPrice,
            _that.tpslByPnl);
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
    TResult? Function(String? positionSize, String? liqPrice,
            TpslByPrice? tpslByPrice, TpslByPnl? tpslByPnl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams() when $default != null:
        return $default(_that.positionSize, _that.liqPrice, _that.tpslByPrice,
            _that.tpslByPnl);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CalculatedOpenOrderParams implements CalculatedOpenOrderParams {
  const _CalculatedOpenOrderParams(
      {this.positionSize, this.liqPrice, this.tpslByPrice, this.tpslByPnl});

  @override
  final String? positionSize;
// 仓位大小
  @override
  final String? liqPrice;
// 强平价格
  @override
  final TpslByPrice? tpslByPrice;
// 用 Price 模式计算止盈金额和止损金额
  @override
  final TpslByPnl? tpslByPnl;

  /// Create a copy of CalculatedOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CalculatedOpenOrderParamsCopyWith<_CalculatedOpenOrderParams>
      get copyWith =>
          __$CalculatedOpenOrderParamsCopyWithImpl<_CalculatedOpenOrderParams>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CalculatedOpenOrderParams &&
            (identical(other.positionSize, positionSize) ||
                other.positionSize == positionSize) &&
            (identical(other.liqPrice, liqPrice) ||
                other.liqPrice == liqPrice) &&
            (identical(other.tpslByPrice, tpslByPrice) ||
                other.tpslByPrice == tpslByPrice) &&
            (identical(other.tpslByPnl, tpslByPnl) ||
                other.tpslByPnl == tpslByPnl));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, positionSize, liqPrice, tpslByPrice, tpslByPnl);

  @override
  String toString() {
    return 'CalculatedOpenOrderParams(positionSize: $positionSize, liqPrice: $liqPrice, tpslByPrice: $tpslByPrice, tpslByPnl: $tpslByPnl)';
  }
}

/// @nodoc
abstract mixin class _$CalculatedOpenOrderParamsCopyWith<$Res>
    implements $CalculatedOpenOrderParamsCopyWith<$Res> {
  factory _$CalculatedOpenOrderParamsCopyWith(_CalculatedOpenOrderParams value,
          $Res Function(_CalculatedOpenOrderParams) _then) =
      __$CalculatedOpenOrderParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? positionSize,
      String? liqPrice,
      TpslByPrice? tpslByPrice,
      TpslByPnl? tpslByPnl});

  @override
  $TpslByPriceCopyWith<$Res>? get tpslByPrice;
  @override
  $TpslByPnlCopyWith<$Res>? get tpslByPnl;
}

/// @nodoc
class __$CalculatedOpenOrderParamsCopyWithImpl<$Res>
    implements _$CalculatedOpenOrderParamsCopyWith<$Res> {
  __$CalculatedOpenOrderParamsCopyWithImpl(this._self, this._then);

  final _CalculatedOpenOrderParams _self;
  final $Res Function(_CalculatedOpenOrderParams) _then;

  /// Create a copy of CalculatedOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionSize = freezed,
    Object? liqPrice = freezed,
    Object? tpslByPrice = freezed,
    Object? tpslByPnl = freezed,
  }) {
    return _then(_CalculatedOpenOrderParams(
      positionSize: freezed == positionSize
          ? _self.positionSize
          : positionSize // ignore: cast_nullable_to_non_nullable
              as String?,
      liqPrice: freezed == liqPrice
          ? _self.liqPrice
          : liqPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      tpslByPrice: freezed == tpslByPrice
          ? _self.tpslByPrice
          : tpslByPrice // ignore: cast_nullable_to_non_nullable
              as TpslByPrice?,
      tpslByPnl: freezed == tpslByPnl
          ? _self.tpslByPnl
          : tpslByPnl // ignore: cast_nullable_to_non_nullable
              as TpslByPnl?,
    ));
  }

  /// Create a copy of CalculatedOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TpslByPriceCopyWith<$Res>? get tpslByPrice {
    if (_self.tpslByPrice == null) {
      return null;
    }

    return $TpslByPriceCopyWith<$Res>(_self.tpslByPrice!, (value) {
      return _then(_self.copyWith(tpslByPrice: value));
    });
  }

  /// Create a copy of CalculatedOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TpslByPnlCopyWith<$Res>? get tpslByPnl {
    if (_self.tpslByPnl == null) {
      return null;
    }

    return $TpslByPnlCopyWith<$Res>(_self.tpslByPnl!, (value) {
      return _then(_self.copyWith(tpslByPnl: value));
    });
  }
}

/// @nodoc
mixin _$TpslByPrice {
  String? get tpShort;
  String? get tpLong;
  String? get slShort;
  String? get slLong;

  /// Create a copy of TpslByPrice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TpslByPriceCopyWith<TpslByPrice> get copyWith =>
      _$TpslByPriceCopyWithImpl<TpslByPrice>(this as TpslByPrice, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TpslByPrice &&
            (identical(other.tpShort, tpShort) || other.tpShort == tpShort) &&
            (identical(other.tpLong, tpLong) || other.tpLong == tpLong) &&
            (identical(other.slShort, slShort) || other.slShort == slShort) &&
            (identical(other.slLong, slLong) || other.slLong == slLong));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, tpShort, tpLong, slShort, slLong);

  @override
  String toString() {
    return 'TpslByPrice(tpShort: $tpShort, tpLong: $tpLong, slShort: $slShort, slLong: $slLong)';
  }
}

/// @nodoc
abstract mixin class $TpslByPriceCopyWith<$Res> {
  factory $TpslByPriceCopyWith(
          TpslByPrice value, $Res Function(TpslByPrice) _then) =
      _$TpslByPriceCopyWithImpl;
  @useResult
  $Res call({String? tpShort, String? tpLong, String? slShort, String? slLong});
}

/// @nodoc
class _$TpslByPriceCopyWithImpl<$Res> implements $TpslByPriceCopyWith<$Res> {
  _$TpslByPriceCopyWithImpl(this._self, this._then);

  final TpslByPrice _self;
  final $Res Function(TpslByPrice) _then;

  /// Create a copy of TpslByPrice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tpShort = freezed,
    Object? tpLong = freezed,
    Object? slShort = freezed,
    Object? slLong = freezed,
  }) {
    return _then(_self.copyWith(
      tpShort: freezed == tpShort
          ? _self.tpShort
          : tpShort // ignore: cast_nullable_to_non_nullable
              as String?,
      tpLong: freezed == tpLong
          ? _self.tpLong
          : tpLong // ignore: cast_nullable_to_non_nullable
              as String?,
      slShort: freezed == slShort
          ? _self.slShort
          : slShort // ignore: cast_nullable_to_non_nullable
              as String?,
      slLong: freezed == slLong
          ? _self.slLong
          : slLong // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TpslByPrice].
extension TpslByPricePatterns on TpslByPrice {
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
    TResult Function(_TpslByPrice value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TpslByPrice() when $default != null:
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
    TResult Function(_TpslByPrice value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpslByPrice():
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
    TResult? Function(_TpslByPrice value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpslByPrice() when $default != null:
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
            String? tpShort, String? tpLong, String? slShort, String? slLong)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TpslByPrice() when $default != null:
        return $default(
            _that.tpShort, _that.tpLong, _that.slShort, _that.slLong);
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
            String? tpShort, String? tpLong, String? slShort, String? slLong)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpslByPrice():
        return $default(
            _that.tpShort, _that.tpLong, _that.slShort, _that.slLong);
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
            String? tpShort, String? tpLong, String? slShort, String? slLong)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpslByPrice() when $default != null:
        return $default(
            _that.tpShort, _that.tpLong, _that.slShort, _that.slLong);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TpslByPrice implements TpslByPrice {
  const _TpslByPrice({this.tpShort, this.tpLong, this.slShort, this.slLong});

  @override
  final String? tpShort;
  @override
  final String? tpLong;
  @override
  final String? slShort;
  @override
  final String? slLong;

  /// Create a copy of TpslByPrice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TpslByPriceCopyWith<_TpslByPrice> get copyWith =>
      __$TpslByPriceCopyWithImpl<_TpslByPrice>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TpslByPrice &&
            (identical(other.tpShort, tpShort) || other.tpShort == tpShort) &&
            (identical(other.tpLong, tpLong) || other.tpLong == tpLong) &&
            (identical(other.slShort, slShort) || other.slShort == slShort) &&
            (identical(other.slLong, slLong) || other.slLong == slLong));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, tpShort, tpLong, slShort, slLong);

  @override
  String toString() {
    return 'TpslByPrice(tpShort: $tpShort, tpLong: $tpLong, slShort: $slShort, slLong: $slLong)';
  }
}

/// @nodoc
abstract mixin class _$TpslByPriceCopyWith<$Res>
    implements $TpslByPriceCopyWith<$Res> {
  factory _$TpslByPriceCopyWith(
          _TpslByPrice value, $Res Function(_TpslByPrice) _then) =
      __$TpslByPriceCopyWithImpl;
  @override
  @useResult
  $Res call({String? tpShort, String? tpLong, String? slShort, String? slLong});
}

/// @nodoc
class __$TpslByPriceCopyWithImpl<$Res> implements _$TpslByPriceCopyWith<$Res> {
  __$TpslByPriceCopyWithImpl(this._self, this._then);

  final _TpslByPrice _self;
  final $Res Function(_TpslByPrice) _then;

  /// Create a copy of TpslByPrice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tpShort = freezed,
    Object? tpLong = freezed,
    Object? slShort = freezed,
    Object? slLong = freezed,
  }) {
    return _then(_TpslByPrice(
      tpShort: freezed == tpShort
          ? _self.tpShort
          : tpShort // ignore: cast_nullable_to_non_nullable
              as String?,
      tpLong: freezed == tpLong
          ? _self.tpLong
          : tpLong // ignore: cast_nullable_to_non_nullable
              as String?,
      slShort: freezed == slShort
          ? _self.slShort
          : slShort // ignore: cast_nullable_to_non_nullable
              as String?,
      slLong: freezed == slLong
          ? _self.slLong
          : slLong // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$TpslByPnl {
  String? get tpShort;
  String? get tpLong;
  String? get slShort;
  String? get slLong;

  /// Create a copy of TpslByPnl
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TpslByPnlCopyWith<TpslByPnl> get copyWith =>
      _$TpslByPnlCopyWithImpl<TpslByPnl>(this as TpslByPnl, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TpslByPnl &&
            (identical(other.tpShort, tpShort) || other.tpShort == tpShort) &&
            (identical(other.tpLong, tpLong) || other.tpLong == tpLong) &&
            (identical(other.slShort, slShort) || other.slShort == slShort) &&
            (identical(other.slLong, slLong) || other.slLong == slLong));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, tpShort, tpLong, slShort, slLong);

  @override
  String toString() {
    return 'TpslByPnl(tpShort: $tpShort, tpLong: $tpLong, slShort: $slShort, slLong: $slLong)';
  }
}

/// @nodoc
abstract mixin class $TpslByPnlCopyWith<$Res> {
  factory $TpslByPnlCopyWith(TpslByPnl value, $Res Function(TpslByPnl) _then) =
      _$TpslByPnlCopyWithImpl;
  @useResult
  $Res call({String? tpShort, String? tpLong, String? slShort, String? slLong});
}

/// @nodoc
class _$TpslByPnlCopyWithImpl<$Res> implements $TpslByPnlCopyWith<$Res> {
  _$TpslByPnlCopyWithImpl(this._self, this._then);

  final TpslByPnl _self;
  final $Res Function(TpslByPnl) _then;

  /// Create a copy of TpslByPnl
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tpShort = freezed,
    Object? tpLong = freezed,
    Object? slShort = freezed,
    Object? slLong = freezed,
  }) {
    return _then(_self.copyWith(
      tpShort: freezed == tpShort
          ? _self.tpShort
          : tpShort // ignore: cast_nullable_to_non_nullable
              as String?,
      tpLong: freezed == tpLong
          ? _self.tpLong
          : tpLong // ignore: cast_nullable_to_non_nullable
              as String?,
      slShort: freezed == slShort
          ? _self.slShort
          : slShort // ignore: cast_nullable_to_non_nullable
              as String?,
      slLong: freezed == slLong
          ? _self.slLong
          : slLong // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TpslByPnl].
extension TpslByPnlPatterns on TpslByPnl {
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
    TResult Function(_TpslByPnl value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TpslByPnl() when $default != null:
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
    TResult Function(_TpslByPnl value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpslByPnl():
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
    TResult? Function(_TpslByPnl value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpslByPnl() when $default != null:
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
            String? tpShort, String? tpLong, String? slShort, String? slLong)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TpslByPnl() when $default != null:
        return $default(
            _that.tpShort, _that.tpLong, _that.slShort, _that.slLong);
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
            String? tpShort, String? tpLong, String? slShort, String? slLong)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpslByPnl():
        return $default(
            _that.tpShort, _that.tpLong, _that.slShort, _that.slLong);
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
            String? tpShort, String? tpLong, String? slShort, String? slLong)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpslByPnl() when $default != null:
        return $default(
            _that.tpShort, _that.tpLong, _that.slShort, _that.slLong);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TpslByPnl implements TpslByPnl {
  const _TpslByPnl({this.tpShort, this.tpLong, this.slShort, this.slLong});

  @override
  final String? tpShort;
  @override
  final String? tpLong;
  @override
  final String? slShort;
  @override
  final String? slLong;

  /// Create a copy of TpslByPnl
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TpslByPnlCopyWith<_TpslByPnl> get copyWith =>
      __$TpslByPnlCopyWithImpl<_TpslByPnl>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TpslByPnl &&
            (identical(other.tpShort, tpShort) || other.tpShort == tpShort) &&
            (identical(other.tpLong, tpLong) || other.tpLong == tpLong) &&
            (identical(other.slShort, slShort) || other.slShort == slShort) &&
            (identical(other.slLong, slLong) || other.slLong == slLong));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, tpShort, tpLong, slShort, slLong);

  @override
  String toString() {
    return 'TpslByPnl(tpShort: $tpShort, tpLong: $tpLong, slShort: $slShort, slLong: $slLong)';
  }
}

/// @nodoc
abstract mixin class _$TpslByPnlCopyWith<$Res>
    implements $TpslByPnlCopyWith<$Res> {
  factory _$TpslByPnlCopyWith(
          _TpslByPnl value, $Res Function(_TpslByPnl) _then) =
      __$TpslByPnlCopyWithImpl;
  @override
  @useResult
  $Res call({String? tpShort, String? tpLong, String? slShort, String? slLong});
}

/// @nodoc
class __$TpslByPnlCopyWithImpl<$Res> implements _$TpslByPnlCopyWith<$Res> {
  __$TpslByPnlCopyWithImpl(this._self, this._then);

  final _TpslByPnl _self;
  final $Res Function(_TpslByPnl) _then;

  /// Create a copy of TpslByPnl
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tpShort = freezed,
    Object? tpLong = freezed,
    Object? slShort = freezed,
    Object? slLong = freezed,
  }) {
    return _then(_TpslByPnl(
      tpShort: freezed == tpShort
          ? _self.tpShort
          : tpShort // ignore: cast_nullable_to_non_nullable
              as String?,
      tpLong: freezed == tpLong
          ? _self.tpLong
          : tpLong // ignore: cast_nullable_to_non_nullable
              as String?,
      slShort: freezed == slShort
          ? _self.slShort
          : slShort // ignore: cast_nullable_to_non_nullable
              as String?,
      slLong: freezed == slLong
          ? _self.slLong
          : slLong // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$CrossMarginReview {
  String? get marginEquity;
  String? get marginUpnl;
  String? get marginLeverage;
  String? get marginHealth;
  String? get marginAvailable;

  /// Create a copy of CrossMarginReview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CrossMarginReviewCopyWith<CrossMarginReview> get copyWith =>
      _$CrossMarginReviewCopyWithImpl<CrossMarginReview>(
          this as CrossMarginReview, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CrossMarginReview &&
            (identical(other.marginEquity, marginEquity) ||
                other.marginEquity == marginEquity) &&
            (identical(other.marginUpnl, marginUpnl) ||
                other.marginUpnl == marginUpnl) &&
            (identical(other.marginLeverage, marginLeverage) ||
                other.marginLeverage == marginLeverage) &&
            (identical(other.marginHealth, marginHealth) ||
                other.marginHealth == marginHealth) &&
            (identical(other.marginAvailable, marginAvailable) ||
                other.marginAvailable == marginAvailable));
  }

  @override
  int get hashCode => Object.hash(runtimeType, marginEquity, marginUpnl,
      marginLeverage, marginHealth, marginAvailable);

  @override
  String toString() {
    return 'CrossMarginReview(marginEquity: $marginEquity, marginUpnl: $marginUpnl, marginLeverage: $marginLeverage, marginHealth: $marginHealth, marginAvailable: $marginAvailable)';
  }
}

/// @nodoc
abstract mixin class $CrossMarginReviewCopyWith<$Res> {
  factory $CrossMarginReviewCopyWith(
          CrossMarginReview value, $Res Function(CrossMarginReview) _then) =
      _$CrossMarginReviewCopyWithImpl;
  @useResult
  $Res call(
      {String? marginEquity,
      String? marginUpnl,
      String? marginLeverage,
      String? marginHealth,
      String? marginAvailable});
}

/// @nodoc
class _$CrossMarginReviewCopyWithImpl<$Res>
    implements $CrossMarginReviewCopyWith<$Res> {
  _$CrossMarginReviewCopyWithImpl(this._self, this._then);

  final CrossMarginReview _self;
  final $Res Function(CrossMarginReview) _then;

  /// Create a copy of CrossMarginReview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? marginEquity = freezed,
    Object? marginUpnl = freezed,
    Object? marginLeverage = freezed,
    Object? marginHealth = freezed,
    Object? marginAvailable = freezed,
  }) {
    return _then(_self.copyWith(
      marginEquity: freezed == marginEquity
          ? _self.marginEquity
          : marginEquity // ignore: cast_nullable_to_non_nullable
              as String?,
      marginUpnl: freezed == marginUpnl
          ? _self.marginUpnl
          : marginUpnl // ignore: cast_nullable_to_non_nullable
              as String?,
      marginLeverage: freezed == marginLeverage
          ? _self.marginLeverage
          : marginLeverage // ignore: cast_nullable_to_non_nullable
              as String?,
      marginHealth: freezed == marginHealth
          ? _self.marginHealth
          : marginHealth // ignore: cast_nullable_to_non_nullable
              as String?,
      marginAvailable: freezed == marginAvailable
          ? _self.marginAvailable
          : marginAvailable // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CrossMarginReview].
extension CrossMarginReviewPatterns on CrossMarginReview {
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
    TResult Function(_CrossMarginReview value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossMarginReview() when $default != null:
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
    TResult Function(_CrossMarginReview value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossMarginReview():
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
    TResult? Function(_CrossMarginReview value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossMarginReview() when $default != null:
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
            String? marginEquity,
            String? marginUpnl,
            String? marginLeverage,
            String? marginHealth,
            String? marginAvailable)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossMarginReview() when $default != null:
        return $default(_that.marginEquity, _that.marginUpnl,
            _that.marginLeverage, _that.marginHealth, _that.marginAvailable);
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
            String? marginEquity,
            String? marginUpnl,
            String? marginLeverage,
            String? marginHealth,
            String? marginAvailable)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossMarginReview():
        return $default(_that.marginEquity, _that.marginUpnl,
            _that.marginLeverage, _that.marginHealth, _that.marginAvailable);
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
            String? marginEquity,
            String? marginUpnl,
            String? marginLeverage,
            String? marginHealth,
            String? marginAvailable)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossMarginReview() when $default != null:
        return $default(_that.marginEquity, _that.marginUpnl,
            _that.marginLeverage, _that.marginHealth, _that.marginAvailable);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CrossMarginReview implements CrossMarginReview {
  const _CrossMarginReview(
      {this.marginEquity,
      this.marginUpnl,
      this.marginLeverage,
      this.marginHealth,
      this.marginAvailable});

  @override
  final String? marginEquity;
  @override
  final String? marginUpnl;
  @override
  final String? marginLeverage;
  @override
  final String? marginHealth;
  @override
  final String? marginAvailable;

  /// Create a copy of CrossMarginReview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CrossMarginReviewCopyWith<_CrossMarginReview> get copyWith =>
      __$CrossMarginReviewCopyWithImpl<_CrossMarginReview>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CrossMarginReview &&
            (identical(other.marginEquity, marginEquity) ||
                other.marginEquity == marginEquity) &&
            (identical(other.marginUpnl, marginUpnl) ||
                other.marginUpnl == marginUpnl) &&
            (identical(other.marginLeverage, marginLeverage) ||
                other.marginLeverage == marginLeverage) &&
            (identical(other.marginHealth, marginHealth) ||
                other.marginHealth == marginHealth) &&
            (identical(other.marginAvailable, marginAvailable) ||
                other.marginAvailable == marginAvailable));
  }

  @override
  int get hashCode => Object.hash(runtimeType, marginEquity, marginUpnl,
      marginLeverage, marginHealth, marginAvailable);

  @override
  String toString() {
    return 'CrossMarginReview(marginEquity: $marginEquity, marginUpnl: $marginUpnl, marginLeverage: $marginLeverage, marginHealth: $marginHealth, marginAvailable: $marginAvailable)';
  }
}

/// @nodoc
abstract mixin class _$CrossMarginReviewCopyWith<$Res>
    implements $CrossMarginReviewCopyWith<$Res> {
  factory _$CrossMarginReviewCopyWith(
          _CrossMarginReview value, $Res Function(_CrossMarginReview) _then) =
      __$CrossMarginReviewCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? marginEquity,
      String? marginUpnl,
      String? marginLeverage,
      String? marginHealth,
      String? marginAvailable});
}

/// @nodoc
class __$CrossMarginReviewCopyWithImpl<$Res>
    implements _$CrossMarginReviewCopyWith<$Res> {
  __$CrossMarginReviewCopyWithImpl(this._self, this._then);

  final _CrossMarginReview _self;
  final $Res Function(_CrossMarginReview) _then;

  /// Create a copy of CrossMarginReview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? marginEquity = freezed,
    Object? marginUpnl = freezed,
    Object? marginLeverage = freezed,
    Object? marginHealth = freezed,
    Object? marginAvailable = freezed,
  }) {
    return _then(_CrossMarginReview(
      marginEquity: freezed == marginEquity
          ? _self.marginEquity
          : marginEquity // ignore: cast_nullable_to_non_nullable
              as String?,
      marginUpnl: freezed == marginUpnl
          ? _self.marginUpnl
          : marginUpnl // ignore: cast_nullable_to_non_nullable
              as String?,
      marginLeverage: freezed == marginLeverage
          ? _self.marginLeverage
          : marginLeverage // ignore: cast_nullable_to_non_nullable
              as String?,
      marginHealth: freezed == marginHealth
          ? _self.marginHealth
          : marginHealth // ignore: cast_nullable_to_non_nullable
              as String?,
      marginAvailable: freezed == marginAvailable
          ? _self.marginAvailable
          : marginAvailable // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
