// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenOrderState {
  List<OpenOrderItemWrap> get items;
  bool get isExecuting;
  Message? get message;

  /// Create a copy of OpenOrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OpenOrderStateCopyWith<OpenOrderState> get copyWith =>
      _$OpenOrderStateCopyWithImpl<OpenOrderState>(
          this as OpenOrderState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OpenOrderState &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.isExecuting, isExecuting) ||
                other.isExecuting == isExecuting) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(items), isExecuting, message);

  @override
  String toString() {
    return 'OpenOrderState(items: $items, isExecuting: $isExecuting, message: $message)';
  }
}

/// @nodoc
abstract mixin class $OpenOrderStateCopyWith<$Res> {
  factory $OpenOrderStateCopyWith(
          OpenOrderState value, $Res Function(OpenOrderState) _then) =
      _$OpenOrderStateCopyWithImpl;
  @useResult
  $Res call(
      {List<OpenOrderItemWrap> items, bool isExecuting, Message? message});

  $MessageCopyWith<$Res>? get message;
}

/// @nodoc
class _$OpenOrderStateCopyWithImpl<$Res>
    implements $OpenOrderStateCopyWith<$Res> {
  _$OpenOrderStateCopyWithImpl(this._self, this._then);

  final OpenOrderState _self;
  final $Res Function(OpenOrderState) _then;

  /// Create a copy of OpenOrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? isExecuting = null,
    Object? message = freezed,
  }) {
    return _then(_self.copyWith(
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<OpenOrderItemWrap>,
      isExecuting: null == isExecuting
          ? _self.isExecuting
          : isExecuting // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message?,
    ));
  }

  /// Create a copy of OpenOrderState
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

/// Adds pattern-matching-related methods to [OpenOrderState].
extension OpenOrderStatePatterns on OpenOrderState {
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
    TResult Function(_OpenOrderState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OpenOrderState() when $default != null:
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
    TResult Function(_OpenOrderState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderState():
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
    TResult? Function(_OpenOrderState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderState() when $default != null:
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
            List<OpenOrderItemWrap> items, bool isExecuting, Message? message)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OpenOrderState() when $default != null:
        return $default(_that.items, _that.isExecuting, _that.message);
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
            List<OpenOrderItemWrap> items, bool isExecuting, Message? message)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderState():
        return $default(_that.items, _that.isExecuting, _that.message);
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
            List<OpenOrderItemWrap> items, bool isExecuting, Message? message)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderState() when $default != null:
        return $default(_that.items, _that.isExecuting, _that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _OpenOrderState implements OpenOrderState {
  const _OpenOrderState(
      {final List<OpenOrderItemWrap> items = const [],
      this.isExecuting = false,
      this.message})
      : _items = items;

  final List<OpenOrderItemWrap> _items;
  @override
  @JsonKey()
  List<OpenOrderItemWrap> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final bool isExecuting;
  @override
  final Message? message;

  /// Create a copy of OpenOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OpenOrderStateCopyWith<_OpenOrderState> get copyWith =>
      __$OpenOrderStateCopyWithImpl<_OpenOrderState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OpenOrderState &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.isExecuting, isExecuting) ||
                other.isExecuting == isExecuting) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_items), isExecuting, message);

  @override
  String toString() {
    return 'OpenOrderState(items: $items, isExecuting: $isExecuting, message: $message)';
  }
}

/// @nodoc
abstract mixin class _$OpenOrderStateCopyWith<$Res>
    implements $OpenOrderStateCopyWith<$Res> {
  factory _$OpenOrderStateCopyWith(
          _OpenOrderState value, $Res Function(_OpenOrderState) _then) =
      __$OpenOrderStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<OpenOrderItemWrap> items, bool isExecuting, Message? message});

  @override
  $MessageCopyWith<$Res>? get message;
}

/// @nodoc
class __$OpenOrderStateCopyWithImpl<$Res>
    implements _$OpenOrderStateCopyWith<$Res> {
  __$OpenOrderStateCopyWithImpl(this._self, this._then);

  final _OpenOrderState _self;
  final $Res Function(_OpenOrderState) _then;

  /// Create a copy of OpenOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
    Object? isExecuting = null,
    Object? message = freezed,
  }) {
    return _then(_OpenOrderState(
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<OpenOrderItemWrap>,
      isExecuting: null == isExecuting
          ? _self.isExecuting
          : isExecuting // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message?,
    ));
  }

  /// Create a copy of OpenOrderState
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
mixin _$OpenOrderItemWrap {
  String get indexPrice;
  OpenOrderItem get openOrderItem;
  String get collateralForUi;
  String get askPriceForUi;
  UserEnterOpenOrderParams get userEnterOpenOrderParams;
  CalculatedOpenOrderParams get calculatedOpenOrderParams;
  bool? get closeOpenOrderSuccess;
  bool? get updateTpSlSuccess;
  bool? get updateAdjustPriceSuccess;

  /// Create a copy of OpenOrderItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OpenOrderItemWrapCopyWith<OpenOrderItemWrap> get copyWith =>
      _$OpenOrderItemWrapCopyWithImpl<OpenOrderItemWrap>(
          this as OpenOrderItemWrap, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OpenOrderItemWrap &&
            (identical(other.indexPrice, indexPrice) ||
                other.indexPrice == indexPrice) &&
            (identical(other.openOrderItem, openOrderItem) ||
                other.openOrderItem == openOrderItem) &&
            (identical(other.collateralForUi, collateralForUi) ||
                other.collateralForUi == collateralForUi) &&
            (identical(other.askPriceForUi, askPriceForUi) ||
                other.askPriceForUi == askPriceForUi) &&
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
            (identical(
                    other.updateAdjustPriceSuccess, updateAdjustPriceSuccess) ||
                other.updateAdjustPriceSuccess == updateAdjustPriceSuccess));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      indexPrice,
      openOrderItem,
      collateralForUi,
      askPriceForUi,
      userEnterOpenOrderParams,
      calculatedOpenOrderParams,
      closeOpenOrderSuccess,
      updateTpSlSuccess,
      updateAdjustPriceSuccess);

  @override
  String toString() {
    return 'OpenOrderItemWrap(indexPrice: $indexPrice, openOrderItem: $openOrderItem, collateralForUi: $collateralForUi, askPriceForUi: $askPriceForUi, userEnterOpenOrderParams: $userEnterOpenOrderParams, calculatedOpenOrderParams: $calculatedOpenOrderParams, closeOpenOrderSuccess: $closeOpenOrderSuccess, updateTpSlSuccess: $updateTpSlSuccess, updateAdjustPriceSuccess: $updateAdjustPriceSuccess)';
  }
}

/// @nodoc
abstract mixin class $OpenOrderItemWrapCopyWith<$Res> {
  factory $OpenOrderItemWrapCopyWith(
          OpenOrderItemWrap value, $Res Function(OpenOrderItemWrap) _then) =
      _$OpenOrderItemWrapCopyWithImpl;
  @useResult
  $Res call(
      {String indexPrice,
      OpenOrderItem openOrderItem,
      String collateralForUi,
      String askPriceForUi,
      UserEnterOpenOrderParams userEnterOpenOrderParams,
      CalculatedOpenOrderParams calculatedOpenOrderParams,
      bool? closeOpenOrderSuccess,
      bool? updateTpSlSuccess,
      bool? updateAdjustPriceSuccess});

  $OpenOrderItemCopyWith<$Res> get openOrderItem;
  $UserEnterOpenOrderParamsCopyWith<$Res> get userEnterOpenOrderParams;
  $CalculatedOpenOrderParamsCopyWith<$Res> get calculatedOpenOrderParams;
}

/// @nodoc
class _$OpenOrderItemWrapCopyWithImpl<$Res>
    implements $OpenOrderItemWrapCopyWith<$Res> {
  _$OpenOrderItemWrapCopyWithImpl(this._self, this._then);

  final OpenOrderItemWrap _self;
  final $Res Function(OpenOrderItemWrap) _then;

  /// Create a copy of OpenOrderItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? indexPrice = null,
    Object? openOrderItem = null,
    Object? collateralForUi = null,
    Object? askPriceForUi = null,
    Object? userEnterOpenOrderParams = null,
    Object? calculatedOpenOrderParams = null,
    Object? closeOpenOrderSuccess = freezed,
    Object? updateTpSlSuccess = freezed,
    Object? updateAdjustPriceSuccess = freezed,
  }) {
    return _then(_self.copyWith(
      indexPrice: null == indexPrice
          ? _self.indexPrice
          : indexPrice // ignore: cast_nullable_to_non_nullable
              as String,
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
      updateAdjustPriceSuccess: freezed == updateAdjustPriceSuccess
          ? _self.updateAdjustPriceSuccess
          : updateAdjustPriceSuccess // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }

  /// Create a copy of OpenOrderItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OpenOrderItemCopyWith<$Res> get openOrderItem {
    return $OpenOrderItemCopyWith<$Res>(_self.openOrderItem, (value) {
      return _then(_self.copyWith(openOrderItem: value));
    });
  }

  /// Create a copy of OpenOrderItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEnterOpenOrderParamsCopyWith<$Res> get userEnterOpenOrderParams {
    return $UserEnterOpenOrderParamsCopyWith<$Res>(
        _self.userEnterOpenOrderParams, (value) {
      return _then(_self.copyWith(userEnterOpenOrderParams: value));
    });
  }

  /// Create a copy of OpenOrderItemWrap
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

/// Adds pattern-matching-related methods to [OpenOrderItemWrap].
extension OpenOrderItemWrapPatterns on OpenOrderItemWrap {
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
    TResult Function(_OpenOrderItemWrap value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItemWrap() when $default != null:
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
    TResult Function(_OpenOrderItemWrap value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItemWrap():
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
    TResult? Function(_OpenOrderItemWrap value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItemWrap() when $default != null:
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
            OpenOrderItem openOrderItem,
            String collateralForUi,
            String askPriceForUi,
            UserEnterOpenOrderParams userEnterOpenOrderParams,
            CalculatedOpenOrderParams calculatedOpenOrderParams,
            bool? closeOpenOrderSuccess,
            bool? updateTpSlSuccess,
            bool? updateAdjustPriceSuccess)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItemWrap() when $default != null:
        return $default(
            _that.indexPrice,
            _that.openOrderItem,
            _that.collateralForUi,
            _that.askPriceForUi,
            _that.userEnterOpenOrderParams,
            _that.calculatedOpenOrderParams,
            _that.closeOpenOrderSuccess,
            _that.updateTpSlSuccess,
            _that.updateAdjustPriceSuccess);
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
            OpenOrderItem openOrderItem,
            String collateralForUi,
            String askPriceForUi,
            UserEnterOpenOrderParams userEnterOpenOrderParams,
            CalculatedOpenOrderParams calculatedOpenOrderParams,
            bool? closeOpenOrderSuccess,
            bool? updateTpSlSuccess,
            bool? updateAdjustPriceSuccess)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItemWrap():
        return $default(
            _that.indexPrice,
            _that.openOrderItem,
            _that.collateralForUi,
            _that.askPriceForUi,
            _that.userEnterOpenOrderParams,
            _that.calculatedOpenOrderParams,
            _that.closeOpenOrderSuccess,
            _that.updateTpSlSuccess,
            _that.updateAdjustPriceSuccess);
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
            OpenOrderItem openOrderItem,
            String collateralForUi,
            String askPriceForUi,
            UserEnterOpenOrderParams userEnterOpenOrderParams,
            CalculatedOpenOrderParams calculatedOpenOrderParams,
            bool? closeOpenOrderSuccess,
            bool? updateTpSlSuccess,
            bool? updateAdjustPriceSuccess)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItemWrap() when $default != null:
        return $default(
            _that.indexPrice,
            _that.openOrderItem,
            _that.collateralForUi,
            _that.askPriceForUi,
            _that.userEnterOpenOrderParams,
            _that.calculatedOpenOrderParams,
            _that.closeOpenOrderSuccess,
            _that.updateTpSlSuccess,
            _that.updateAdjustPriceSuccess);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _OpenOrderItemWrap implements OpenOrderItemWrap {
  const _OpenOrderItemWrap(
      {required this.indexPrice,
      required this.openOrderItem,
      required this.collateralForUi,
      required this.askPriceForUi,
      required this.userEnterOpenOrderParams,
      required this.calculatedOpenOrderParams,
      required this.closeOpenOrderSuccess,
      required this.updateTpSlSuccess,
      required this.updateAdjustPriceSuccess});

  @override
  final String indexPrice;
  @override
  final OpenOrderItem openOrderItem;
  @override
  final String collateralForUi;
  @override
  final String askPriceForUi;
  @override
  final UserEnterOpenOrderParams userEnterOpenOrderParams;
  @override
  final CalculatedOpenOrderParams calculatedOpenOrderParams;
  @override
  final bool? closeOpenOrderSuccess;
  @override
  final bool? updateTpSlSuccess;
  @override
  final bool? updateAdjustPriceSuccess;

  /// Create a copy of OpenOrderItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OpenOrderItemWrapCopyWith<_OpenOrderItemWrap> get copyWith =>
      __$OpenOrderItemWrapCopyWithImpl<_OpenOrderItemWrap>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OpenOrderItemWrap &&
            (identical(other.indexPrice, indexPrice) ||
                other.indexPrice == indexPrice) &&
            (identical(other.openOrderItem, openOrderItem) ||
                other.openOrderItem == openOrderItem) &&
            (identical(other.collateralForUi, collateralForUi) ||
                other.collateralForUi == collateralForUi) &&
            (identical(other.askPriceForUi, askPriceForUi) ||
                other.askPriceForUi == askPriceForUi) &&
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
            (identical(
                    other.updateAdjustPriceSuccess, updateAdjustPriceSuccess) ||
                other.updateAdjustPriceSuccess == updateAdjustPriceSuccess));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      indexPrice,
      openOrderItem,
      collateralForUi,
      askPriceForUi,
      userEnterOpenOrderParams,
      calculatedOpenOrderParams,
      closeOpenOrderSuccess,
      updateTpSlSuccess,
      updateAdjustPriceSuccess);

  @override
  String toString() {
    return 'OpenOrderItemWrap(indexPrice: $indexPrice, openOrderItem: $openOrderItem, collateralForUi: $collateralForUi, askPriceForUi: $askPriceForUi, userEnterOpenOrderParams: $userEnterOpenOrderParams, calculatedOpenOrderParams: $calculatedOpenOrderParams, closeOpenOrderSuccess: $closeOpenOrderSuccess, updateTpSlSuccess: $updateTpSlSuccess, updateAdjustPriceSuccess: $updateAdjustPriceSuccess)';
  }
}

/// @nodoc
abstract mixin class _$OpenOrderItemWrapCopyWith<$Res>
    implements $OpenOrderItemWrapCopyWith<$Res> {
  factory _$OpenOrderItemWrapCopyWith(
          _OpenOrderItemWrap value, $Res Function(_OpenOrderItemWrap) _then) =
      __$OpenOrderItemWrapCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String indexPrice,
      OpenOrderItem openOrderItem,
      String collateralForUi,
      String askPriceForUi,
      UserEnterOpenOrderParams userEnterOpenOrderParams,
      CalculatedOpenOrderParams calculatedOpenOrderParams,
      bool? closeOpenOrderSuccess,
      bool? updateTpSlSuccess,
      bool? updateAdjustPriceSuccess});

  @override
  $OpenOrderItemCopyWith<$Res> get openOrderItem;
  @override
  $UserEnterOpenOrderParamsCopyWith<$Res> get userEnterOpenOrderParams;
  @override
  $CalculatedOpenOrderParamsCopyWith<$Res> get calculatedOpenOrderParams;
}

/// @nodoc
class __$OpenOrderItemWrapCopyWithImpl<$Res>
    implements _$OpenOrderItemWrapCopyWith<$Res> {
  __$OpenOrderItemWrapCopyWithImpl(this._self, this._then);

  final _OpenOrderItemWrap _self;
  final $Res Function(_OpenOrderItemWrap) _then;

  /// Create a copy of OpenOrderItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? indexPrice = null,
    Object? openOrderItem = null,
    Object? collateralForUi = null,
    Object? askPriceForUi = null,
    Object? userEnterOpenOrderParams = null,
    Object? calculatedOpenOrderParams = null,
    Object? closeOpenOrderSuccess = freezed,
    Object? updateTpSlSuccess = freezed,
    Object? updateAdjustPriceSuccess = freezed,
  }) {
    return _then(_OpenOrderItemWrap(
      indexPrice: null == indexPrice
          ? _self.indexPrice
          : indexPrice // ignore: cast_nullable_to_non_nullable
              as String,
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
      updateAdjustPriceSuccess: freezed == updateAdjustPriceSuccess
          ? _self.updateAdjustPriceSuccess
          : updateAdjustPriceSuccess // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }

  /// Create a copy of OpenOrderItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OpenOrderItemCopyWith<$Res> get openOrderItem {
    return $OpenOrderItemCopyWith<$Res>(_self.openOrderItem, (value) {
      return _then(_self.copyWith(openOrderItem: value));
    });
  }

  /// Create a copy of OpenOrderItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEnterOpenOrderParamsCopyWith<$Res> get userEnterOpenOrderParams {
    return $UserEnterOpenOrderParamsCopyWith<$Res>(
        _self.userEnterOpenOrderParams, (value) {
      return _then(_self.copyWith(userEnterOpenOrderParams: value));
    });
  }

  /// Create a copy of OpenOrderItemWrap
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
