// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_order_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenOrderDetailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OpenOrderDetailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderDetailState()';
  }
}

/// @nodoc
class $OpenOrderDetailStateCopyWith<$Res> {
  $OpenOrderDetailStateCopyWith(
      OpenOrderDetailState _, $Res Function(OpenOrderDetailState) __);
}

/// Adds pattern-matching-related methods to [OpenOrderDetailState].
extension OpenOrderDetailStatePatterns on OpenOrderDetailState {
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
            OpenOrderItem openOrderItem,
            String collateralForUi,
            String askPriceForUi,
            String indexPrice,
            UserEnterOpenOrderParams userEnterOpenOrderParams,
            CalculatedOpenOrderParams calculatedOpenOrderParams,
            bool? closeOpenOrderSuccess,
            bool? updateTpSlSuccess,
            String? errorMessage)?
        loaded,
    TResult Function(String error, String openOrderId)? loadedFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Loaded() when loaded != null:
        return loaded(
            _that.openOrderItem,
            _that.collateralForUi,
            _that.askPriceForUi,
            _that.indexPrice,
            _that.userEnterOpenOrderParams,
            _that.calculatedOpenOrderParams,
            _that.closeOpenOrderSuccess,
            _that.updateTpSlSuccess,
            _that.errorMessage);
      case LoadedFailure() when loadedFailure != null:
        return loadedFailure(_that.error, _that.openOrderId);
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
            OpenOrderItem openOrderItem,
            String collateralForUi,
            String askPriceForUi,
            String indexPrice,
            UserEnterOpenOrderParams userEnterOpenOrderParams,
            CalculatedOpenOrderParams calculatedOpenOrderParams,
            bool? closeOpenOrderSuccess,
            bool? updateTpSlSuccess,
            String? errorMessage)
        loaded,
    required TResult Function(String error, String openOrderId) loadedFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case Loaded():
        return loaded(
            _that.openOrderItem,
            _that.collateralForUi,
            _that.askPriceForUi,
            _that.indexPrice,
            _that.userEnterOpenOrderParams,
            _that.calculatedOpenOrderParams,
            _that.closeOpenOrderSuccess,
            _that.updateTpSlSuccess,
            _that.errorMessage);
      case LoadedFailure():
        return loadedFailure(_that.error, _that.openOrderId);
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
            OpenOrderItem openOrderItem,
            String collateralForUi,
            String askPriceForUi,
            String indexPrice,
            UserEnterOpenOrderParams userEnterOpenOrderParams,
            CalculatedOpenOrderParams calculatedOpenOrderParams,
            bool? closeOpenOrderSuccess,
            bool? updateTpSlSuccess,
            String? errorMessage)?
        loaded,
    TResult? Function(String error, String openOrderId)? loadedFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Loaded() when loaded != null:
        return loaded(
            _that.openOrderItem,
            _that.collateralForUi,
            _that.askPriceForUi,
            _that.indexPrice,
            _that.userEnterOpenOrderParams,
            _that.calculatedOpenOrderParams,
            _that.closeOpenOrderSuccess,
            _that.updateTpSlSuccess,
            _that.errorMessage);
      case LoadedFailure() when loadedFailure != null:
        return loadedFailure(_that.error, _that.openOrderId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements OpenOrderDetailState {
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
    return 'OpenOrderDetailState.initial()';
  }
}

/// @nodoc

class Loaded implements OpenOrderDetailState {
  const Loaded(
      {required this.openOrderItem,
      required this.collateralForUi,
      required this.askPriceForUi,
      required this.indexPrice,
      required this.userEnterOpenOrderParams,
      required this.calculatedOpenOrderParams,
      required this.closeOpenOrderSuccess,
      required this.updateTpSlSuccess,
      required this.errorMessage});

  final OpenOrderItem openOrderItem;
  final String collateralForUi;
  final String askPriceForUi;
  final String indexPrice;
  final UserEnterOpenOrderParams userEnterOpenOrderParams;
  final CalculatedOpenOrderParams calculatedOpenOrderParams;
  final bool? closeOpenOrderSuccess;
  final bool? updateTpSlSuccess;
  final String? errorMessage;

  /// Create a copy of OpenOrderDetailState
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
            (identical(other.openOrderItem, openOrderItem) ||
                other.openOrderItem == openOrderItem) &&
            (identical(other.collateralForUi, collateralForUi) ||
                other.collateralForUi == collateralForUi) &&
            (identical(other.askPriceForUi, askPriceForUi) ||
                other.askPriceForUi == askPriceForUi) &&
            (identical(other.indexPrice, indexPrice) ||
                other.indexPrice == indexPrice) &&
            (identical(
                    other.userEnterOpenOrderParams, userEnterOpenOrderParams) ||
                other.userEnterOpenOrderParams == userEnterOpenOrderParams) &&
            (identical(other.calculatedOpenOrderParams,
                    calculatedOpenOrderParams) ||
                other.calculatedOpenOrderParams == calculatedOpenOrderParams) &&
            (identical(other.closeOpenOrderSuccess, closeOpenOrderSuccess) ||
                other.closeOpenOrderSuccess == closeOpenOrderSuccess) &&
            (identical(other.updateTpSlSuccess, updateTpSlSuccess) ||
                other.updateTpSlSuccess == updateTpSlSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      openOrderItem,
      collateralForUi,
      askPriceForUi,
      indexPrice,
      userEnterOpenOrderParams,
      calculatedOpenOrderParams,
      closeOpenOrderSuccess,
      updateTpSlSuccess,
      errorMessage);

  @override
  String toString() {
    return 'OpenOrderDetailState.loaded(openOrderItem: $openOrderItem, collateralForUi: $collateralForUi, askPriceForUi: $askPriceForUi, indexPrice: $indexPrice, userEnterOpenOrderParams: $userEnterOpenOrderParams, calculatedOpenOrderParams: $calculatedOpenOrderParams, closeOpenOrderSuccess: $closeOpenOrderSuccess, updateTpSlSuccess: $updateTpSlSuccess, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res>
    implements $OpenOrderDetailStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) =
      _$LoadedCopyWithImpl;
  @useResult
  $Res call(
      {OpenOrderItem openOrderItem,
      String collateralForUi,
      String askPriceForUi,
      String indexPrice,
      UserEnterOpenOrderParams userEnterOpenOrderParams,
      CalculatedOpenOrderParams calculatedOpenOrderParams,
      bool? closeOpenOrderSuccess,
      bool? updateTpSlSuccess,
      String? errorMessage});

  $OpenOrderItemCopyWith<$Res> get openOrderItem;
  $UserEnterOpenOrderParamsCopyWith<$Res> get userEnterOpenOrderParams;
  $CalculatedOpenOrderParamsCopyWith<$Res> get calculatedOpenOrderParams;
}

/// @nodoc
class _$LoadedCopyWithImpl<$Res> implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

  /// Create a copy of OpenOrderDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderItem = null,
    Object? collateralForUi = null,
    Object? askPriceForUi = null,
    Object? indexPrice = null,
    Object? userEnterOpenOrderParams = null,
    Object? calculatedOpenOrderParams = null,
    Object? closeOpenOrderSuccess = freezed,
    Object? updateTpSlSuccess = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(Loaded(
      openOrderItem: null == openOrderItem
          ? _self.openOrderItem
          : openOrderItem // ignore: cast_nullable_to_non_nullable
              as OpenOrderItem,
      collateralForUi: null == collateralForUi
          ? _self.collateralForUi
          : collateralForUi // ignore: cast_nullable_to_non_nullable
              as String,
      askPriceForUi: null == askPriceForUi
          ? _self.askPriceForUi
          : askPriceForUi // ignore: cast_nullable_to_non_nullable
              as String,
      indexPrice: null == indexPrice
          ? _self.indexPrice
          : indexPrice // ignore: cast_nullable_to_non_nullable
              as String,
      userEnterOpenOrderParams: null == userEnterOpenOrderParams
          ? _self.userEnterOpenOrderParams
          : userEnterOpenOrderParams // ignore: cast_nullable_to_non_nullable
              as UserEnterOpenOrderParams,
      calculatedOpenOrderParams: null == calculatedOpenOrderParams
          ? _self.calculatedOpenOrderParams
          : calculatedOpenOrderParams // ignore: cast_nullable_to_non_nullable
              as CalculatedOpenOrderParams,
      closeOpenOrderSuccess: freezed == closeOpenOrderSuccess
          ? _self.closeOpenOrderSuccess
          : closeOpenOrderSuccess // ignore: cast_nullable_to_non_nullable
              as bool?,
      updateTpSlSuccess: freezed == updateTpSlSuccess
          ? _self.updateTpSlSuccess
          : updateTpSlSuccess // ignore: cast_nullable_to_non_nullable
              as bool?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of OpenOrderDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OpenOrderItemCopyWith<$Res> get openOrderItem {
    return $OpenOrderItemCopyWith<$Res>(_self.openOrderItem, (value) {
      return _then(_self.copyWith(openOrderItem: value));
    });
  }

  /// Create a copy of OpenOrderDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEnterOpenOrderParamsCopyWith<$Res> get userEnterOpenOrderParams {
    return $UserEnterOpenOrderParamsCopyWith<$Res>(
        _self.userEnterOpenOrderParams, (value) {
      return _then(_self.copyWith(userEnterOpenOrderParams: value));
    });
  }

  /// Create a copy of OpenOrderDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CalculatedOpenOrderParamsCopyWith<$Res> get calculatedOpenOrderParams {
    return $CalculatedOpenOrderParamsCopyWith<$Res>(
        _self.calculatedOpenOrderParams, (value) {
      return _then(_self.copyWith(calculatedOpenOrderParams: value));
    });
  }
}

/// @nodoc

class LoadedFailure implements OpenOrderDetailState {
  const LoadedFailure({required this.error, required this.openOrderId});

  final String error;
  final String openOrderId;

  /// Create a copy of OpenOrderDetailState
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, openOrderId);

  @override
  String toString() {
    return 'OpenOrderDetailState.loadedFailure(error: $error, openOrderId: $openOrderId)';
  }
}

/// @nodoc
abstract mixin class $LoadedFailureCopyWith<$Res>
    implements $OpenOrderDetailStateCopyWith<$Res> {
  factory $LoadedFailureCopyWith(
          LoadedFailure value, $Res Function(LoadedFailure) _then) =
      _$LoadedFailureCopyWithImpl;
  @useResult
  $Res call({String error, String openOrderId});
}

/// @nodoc
class _$LoadedFailureCopyWithImpl<$Res>
    implements $LoadedFailureCopyWith<$Res> {
  _$LoadedFailureCopyWithImpl(this._self, this._then);

  final LoadedFailure _self;
  final $Res Function(LoadedFailure) _then;

  /// Create a copy of OpenOrderDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
    Object? openOrderId = null,
  }) {
    return _then(LoadedFailure(
      error: null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
      openOrderId: null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$UserEnterOpenOrderParams {
  String get price;
  TpSlType get tpslType;
  String get takeProfit;
  String get stopLoss;

  /// Create a copy of UserEnterOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserEnterOpenOrderParamsCopyWith<UserEnterOpenOrderParams> get copyWith =>
      _$UserEnterOpenOrderParamsCopyWithImpl<UserEnterOpenOrderParams>(
          this as UserEnterOpenOrderParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserEnterOpenOrderParams &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.tpslType, tpslType) ||
                other.tpslType == tpslType) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, price, tpslType, takeProfit, stopLoss);

  @override
  String toString() {
    return 'UserEnterOpenOrderParams(price: $price, tpslType: $tpslType, takeProfit: $takeProfit, stopLoss: $stopLoss)';
  }
}

/// @nodoc
abstract mixin class $UserEnterOpenOrderParamsCopyWith<$Res> {
  factory $UserEnterOpenOrderParamsCopyWith(UserEnterOpenOrderParams value,
          $Res Function(UserEnterOpenOrderParams) _then) =
      _$UserEnterOpenOrderParamsCopyWithImpl;
  @useResult
  $Res call(
      {String price, TpSlType tpslType, String takeProfit, String stopLoss});
}

/// @nodoc
class _$UserEnterOpenOrderParamsCopyWithImpl<$Res>
    implements $UserEnterOpenOrderParamsCopyWith<$Res> {
  _$UserEnterOpenOrderParamsCopyWithImpl(this._self, this._then);

  final UserEnterOpenOrderParams _self;
  final $Res Function(UserEnterOpenOrderParams) _then;

  /// Create a copy of UserEnterOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? price = null,
    Object? tpslType = null,
    Object? takeProfit = null,
    Object? stopLoss = null,
  }) {
    return _then(_self.copyWith(
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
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
    ));
  }
}

/// Adds pattern-matching-related methods to [UserEnterOpenOrderParams].
extension UserEnterOpenOrderParamsPatterns on UserEnterOpenOrderParams {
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
    TResult Function(_UserEnterOpenOrderParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserEnterOpenOrderParams() when $default != null:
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
    TResult Function(_UserEnterOpenOrderParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterOpenOrderParams():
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
    TResult? Function(_UserEnterOpenOrderParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterOpenOrderParams() when $default != null:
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
    TResult Function(String price, TpSlType tpslType, String takeProfit,
            String stopLoss)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserEnterOpenOrderParams() when $default != null:
        return $default(
            _that.price, _that.tpslType, _that.takeProfit, _that.stopLoss);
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
            String price, TpSlType tpslType, String takeProfit, String stopLoss)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterOpenOrderParams():
        return $default(
            _that.price, _that.tpslType, _that.takeProfit, _that.stopLoss);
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
    TResult? Function(String price, TpSlType tpslType, String takeProfit,
            String stopLoss)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserEnterOpenOrderParams() when $default != null:
        return $default(
            _that.price, _that.tpslType, _that.takeProfit, _that.stopLoss);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UserEnterOpenOrderParams implements UserEnterOpenOrderParams {
  const _UserEnterOpenOrderParams(
      {required this.price,
      required this.tpslType,
      required this.takeProfit,
      required this.stopLoss});

  @override
  final String price;
  @override
  final TpSlType tpslType;
  @override
  final String takeProfit;
  @override
  final String stopLoss;

  /// Create a copy of UserEnterOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserEnterOpenOrderParamsCopyWith<_UserEnterOpenOrderParams> get copyWith =>
      __$UserEnterOpenOrderParamsCopyWithImpl<_UserEnterOpenOrderParams>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserEnterOpenOrderParams &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.tpslType, tpslType) ||
                other.tpslType == tpslType) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, price, tpslType, takeProfit, stopLoss);

  @override
  String toString() {
    return 'UserEnterOpenOrderParams(price: $price, tpslType: $tpslType, takeProfit: $takeProfit, stopLoss: $stopLoss)';
  }
}

/// @nodoc
abstract mixin class _$UserEnterOpenOrderParamsCopyWith<$Res>
    implements $UserEnterOpenOrderParamsCopyWith<$Res> {
  factory _$UserEnterOpenOrderParamsCopyWith(_UserEnterOpenOrderParams value,
          $Res Function(_UserEnterOpenOrderParams) _then) =
      __$UserEnterOpenOrderParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String price, TpSlType tpslType, String takeProfit, String stopLoss});
}

/// @nodoc
class __$UserEnterOpenOrderParamsCopyWithImpl<$Res>
    implements _$UserEnterOpenOrderParamsCopyWith<$Res> {
  __$UserEnterOpenOrderParamsCopyWithImpl(this._self, this._then);

  final _UserEnterOpenOrderParams _self;
  final $Res Function(_UserEnterOpenOrderParams) _then;

  /// Create a copy of UserEnterOpenOrderParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? price = null,
    Object? tpslType = null,
    Object? takeProfit = null,
    Object? stopLoss = null,
  }) {
    return _then(_UserEnterOpenOrderParams(
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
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
    ));
  }
}

/// @nodoc
mixin _$CalculatedOpenOrderParams {
  String? get tpPnl;
  String? get slPnl;
  String? get tpPrice;
  String? get slPrice;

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
            (identical(other.tpPnl, tpPnl) || other.tpPnl == tpPnl) &&
            (identical(other.slPnl, slPnl) || other.slPnl == slPnl) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tpPnl, slPnl, tpPrice, slPrice);

  @override
  String toString() {
    return 'CalculatedOpenOrderParams(tpPnl: $tpPnl, slPnl: $slPnl, tpPrice: $tpPrice, slPrice: $slPrice)';
  }
}

/// @nodoc
abstract mixin class $CalculatedOpenOrderParamsCopyWith<$Res> {
  factory $CalculatedOpenOrderParamsCopyWith(CalculatedOpenOrderParams value,
          $Res Function(CalculatedOpenOrderParams) _then) =
      _$CalculatedOpenOrderParamsCopyWithImpl;
  @useResult
  $Res call({String? tpPnl, String? slPnl, String? tpPrice, String? slPrice});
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
    Object? tpPnl = freezed,
    Object? slPnl = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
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
    ));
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
    TResult Function(
            String? tpPnl, String? slPnl, String? tpPrice, String? slPrice)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams() when $default != null:
        return $default(_that.tpPnl, _that.slPnl, _that.tpPrice, _that.slPrice);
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
            String? tpPnl, String? slPnl, String? tpPrice, String? slPrice)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams():
        return $default(_that.tpPnl, _that.slPnl, _that.tpPrice, _that.slPrice);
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
            String? tpPnl, String? slPnl, String? tpPrice, String? slPrice)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalculatedOpenOrderParams() when $default != null:
        return $default(_that.tpPnl, _that.slPnl, _that.tpPrice, _that.slPrice);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CalculatedOpenOrderParams extends CalculatedOpenOrderParams {
  const _CalculatedOpenOrderParams(
      {required this.tpPnl,
      required this.slPnl,
      required this.tpPrice,
      required this.slPrice})
      : super._();

  @override
  final String? tpPnl;
  @override
  final String? slPnl;
  @override
  final String? tpPrice;
  @override
  final String? slPrice;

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
            (identical(other.tpPnl, tpPnl) || other.tpPnl == tpPnl) &&
            (identical(other.slPnl, slPnl) || other.slPnl == slPnl) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tpPnl, slPnl, tpPrice, slPrice);

  @override
  String toString() {
    return 'CalculatedOpenOrderParams(tpPnl: $tpPnl, slPnl: $slPnl, tpPrice: $tpPrice, slPrice: $slPrice)';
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
  $Res call({String? tpPnl, String? slPnl, String? tpPrice, String? slPrice});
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
    Object? tpPnl = freezed,
    Object? slPnl = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
  }) {
    return _then(_CalculatedOpenOrderParams(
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
    ));
  }
}

// dart format on
