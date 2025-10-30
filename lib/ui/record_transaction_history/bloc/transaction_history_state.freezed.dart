// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransactionHistoryState {
  bool get isLoading;
  bool get isLoadingMore;
  List<TransactionHistoryItemState> get items;
  bool get hasReachedMax;
  int get currentPage;
  String? get errorMessage;

  /// Create a copy of TransactionHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransactionHistoryStateCopyWith<TransactionHistoryState> get copyWith =>
      _$TransactionHistoryStateCopyWithImpl<TransactionHistoryState>(
          this as TransactionHistoryState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransactionHistoryState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isLoadingMore,
      const DeepCollectionEquality().hash(items),
      hasReachedMax,
      currentPage,
      errorMessage);

  @override
  String toString() {
    return 'TransactionHistoryState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, items: $items, hasReachedMax: $hasReachedMax, currentPage: $currentPage, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $TransactionHistoryStateCopyWith<$Res> {
  factory $TransactionHistoryStateCopyWith(TransactionHistoryState value,
          $Res Function(TransactionHistoryState) _then) =
      _$TransactionHistoryStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool isLoadingMore,
      List<TransactionHistoryItemState> items,
      bool hasReachedMax,
      int currentPage,
      String? errorMessage});
}

/// @nodoc
class _$TransactionHistoryStateCopyWithImpl<$Res>
    implements $TransactionHistoryStateCopyWith<$Res> {
  _$TransactionHistoryStateCopyWithImpl(this._self, this._then);

  final TransactionHistoryState _self;
  final $Res Function(TransactionHistoryState) _then;

  /// Create a copy of TransactionHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? items = null,
    Object? hasReachedMax = null,
    Object? currentPage = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMore: null == isLoadingMore
          ? _self.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<TransactionHistoryItemState>,
      hasReachedMax: null == hasReachedMax
          ? _self.hasReachedMax
          : hasReachedMax // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _self.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TransactionHistoryState].
extension TransactionHistoryStatePatterns on TransactionHistoryState {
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
    TResult Function(_TransactionHistoryState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryState() when $default != null:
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
    TResult Function(_TransactionHistoryState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryState():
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
    TResult? Function(_TransactionHistoryState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryState() when $default != null:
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
            bool isLoading,
            bool isLoadingMore,
            List<TransactionHistoryItemState> items,
            bool hasReachedMax,
            int currentPage,
            String? errorMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryState() when $default != null:
        return $default(_that.isLoading, _that.isLoadingMore, _that.items,
            _that.hasReachedMax, _that.currentPage, _that.errorMessage);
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
            bool isLoading,
            bool isLoadingMore,
            List<TransactionHistoryItemState> items,
            bool hasReachedMax,
            int currentPage,
            String? errorMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryState():
        return $default(_that.isLoading, _that.isLoadingMore, _that.items,
            _that.hasReachedMax, _that.currentPage, _that.errorMessage);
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
            bool isLoading,
            bool isLoadingMore,
            List<TransactionHistoryItemState> items,
            bool hasReachedMax,
            int currentPage,
            String? errorMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryState() when $default != null:
        return $default(_that.isLoading, _that.isLoadingMore, _that.items,
            _that.hasReachedMax, _that.currentPage, _that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TransactionHistoryState implements TransactionHistoryState {
  const _TransactionHistoryState(
      {this.isLoading = false,
      this.isLoadingMore = false,
      final List<TransactionHistoryItemState> items = const [],
      this.hasReachedMax = false,
      this.currentPage = 1,
      this.errorMessage})
      : _items = items;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isLoadingMore;
  final List<TransactionHistoryItemState> _items;
  @override
  @JsonKey()
  List<TransactionHistoryItemState> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final bool hasReachedMax;
  @override
  @JsonKey()
  final int currentPage;
  @override
  final String? errorMessage;

  /// Create a copy of TransactionHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransactionHistoryStateCopyWith<_TransactionHistoryState> get copyWith =>
      __$TransactionHistoryStateCopyWithImpl<_TransactionHistoryState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransactionHistoryState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isLoadingMore,
      const DeepCollectionEquality().hash(_items),
      hasReachedMax,
      currentPage,
      errorMessage);

  @override
  String toString() {
    return 'TransactionHistoryState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, items: $items, hasReachedMax: $hasReachedMax, currentPage: $currentPage, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class _$TransactionHistoryStateCopyWith<$Res>
    implements $TransactionHistoryStateCopyWith<$Res> {
  factory _$TransactionHistoryStateCopyWith(_TransactionHistoryState value,
          $Res Function(_TransactionHistoryState) _then) =
      __$TransactionHistoryStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isLoadingMore,
      List<TransactionHistoryItemState> items,
      bool hasReachedMax,
      int currentPage,
      String? errorMessage});
}

/// @nodoc
class __$TransactionHistoryStateCopyWithImpl<$Res>
    implements _$TransactionHistoryStateCopyWith<$Res> {
  __$TransactionHistoryStateCopyWithImpl(this._self, this._then);

  final _TransactionHistoryState _self;
  final $Res Function(_TransactionHistoryState) _then;

  /// Create a copy of TransactionHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? items = null,
    Object? hasReachedMax = null,
    Object? currentPage = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_TransactionHistoryState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMore: null == isLoadingMore
          ? _self.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<TransactionHistoryItemState>,
      hasReachedMax: null == hasReachedMax
          ? _self.hasReachedMax
          : hasReachedMax // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _self.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$TransactionHistoryItemState {
  TransactionHistoryItem? get item;

  /// Create a copy of TransactionHistoryItemState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransactionHistoryItemStateCopyWith<TransactionHistoryItemState>
      get copyWith => _$TransactionHistoryItemStateCopyWithImpl<
              TransactionHistoryItemState>(
          this as TransactionHistoryItemState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransactionHistoryItemState &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, item);

  @override
  String toString() {
    return 'TransactionHistoryItemState(item: $item)';
  }
}

/// @nodoc
abstract mixin class $TransactionHistoryItemStateCopyWith<$Res> {
  factory $TransactionHistoryItemStateCopyWith(
          TransactionHistoryItemState value,
          $Res Function(TransactionHistoryItemState) _then) =
      _$TransactionHistoryItemStateCopyWithImpl;
  @useResult
  $Res call({TransactionHistoryItem? item});

  $TransactionHistoryItemCopyWith<$Res>? get item;
}

/// @nodoc
class _$TransactionHistoryItemStateCopyWithImpl<$Res>
    implements $TransactionHistoryItemStateCopyWith<$Res> {
  _$TransactionHistoryItemStateCopyWithImpl(this._self, this._then);

  final TransactionHistoryItemState _self;
  final $Res Function(TransactionHistoryItemState) _then;

  /// Create a copy of TransactionHistoryItemState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? item = freezed,
  }) {
    return _then(_self.copyWith(
      item: freezed == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as TransactionHistoryItem?,
    ));
  }

  /// Create a copy of TransactionHistoryItemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TransactionHistoryItemCopyWith<$Res>? get item {
    if (_self.item == null) {
      return null;
    }

    return $TransactionHistoryItemCopyWith<$Res>(_self.item!, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// Adds pattern-matching-related methods to [TransactionHistoryItemState].
extension TransactionHistoryItemStatePatterns on TransactionHistoryItemState {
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
    TResult Function(_TransactionHistoryItemState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryItemState() when $default != null:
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
    TResult Function(_TransactionHistoryItemState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryItemState():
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
    TResult? Function(_TransactionHistoryItemState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryItemState() when $default != null:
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
    TResult Function(TransactionHistoryItem? item)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryItemState() when $default != null:
        return $default(_that.item);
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
    TResult Function(TransactionHistoryItem? item) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryItemState():
        return $default(_that.item);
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
    TResult? Function(TransactionHistoryItem? item)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryItemState() when $default != null:
        return $default(_that.item);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TransactionHistoryItemState implements TransactionHistoryItemState {
  const _TransactionHistoryItemState({this.item});

  @override
  final TransactionHistoryItem? item;

  /// Create a copy of TransactionHistoryItemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransactionHistoryItemStateCopyWith<_TransactionHistoryItemState>
      get copyWith => __$TransactionHistoryItemStateCopyWithImpl<
          _TransactionHistoryItemState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransactionHistoryItemState &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, item);

  @override
  String toString() {
    return 'TransactionHistoryItemState(item: $item)';
  }
}

/// @nodoc
abstract mixin class _$TransactionHistoryItemStateCopyWith<$Res>
    implements $TransactionHistoryItemStateCopyWith<$Res> {
  factory _$TransactionHistoryItemStateCopyWith(
          _TransactionHistoryItemState value,
          $Res Function(_TransactionHistoryItemState) _then) =
      __$TransactionHistoryItemStateCopyWithImpl;
  @override
  @useResult
  $Res call({TransactionHistoryItem? item});

  @override
  $TransactionHistoryItemCopyWith<$Res>? get item;
}

/// @nodoc
class __$TransactionHistoryItemStateCopyWithImpl<$Res>
    implements _$TransactionHistoryItemStateCopyWith<$Res> {
  __$TransactionHistoryItemStateCopyWithImpl(this._self, this._then);

  final _TransactionHistoryItemState _self;
  final $Res Function(_TransactionHistoryItemState) _then;

  /// Create a copy of TransactionHistoryItemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? item = freezed,
  }) {
    return _then(_TransactionHistoryItemState(
      item: freezed == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as TransactionHistoryItem?,
    ));
  }

  /// Create a copy of TransactionHistoryItemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TransactionHistoryItemCopyWith<$Res>? get item {
    if (_self.item == null) {
      return null;
    }

    return $TransactionHistoryItemCopyWith<$Res>(_self.item!, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// @nodoc
mixin _$TransactionHistoryDetailState {
  String get orderProfit;
  String get profitShare;
  String get feeSaved;
  String get myEffectiveFeeRate;
  String get otherExchangeFeeRate;
  String get cumulativeFeeSavings;

  /// Create a copy of TransactionHistoryDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransactionHistoryDetailStateCopyWith<TransactionHistoryDetailState>
      get copyWith => _$TransactionHistoryDetailStateCopyWithImpl<
              TransactionHistoryDetailState>(
          this as TransactionHistoryDetailState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransactionHistoryDetailState &&
            (identical(other.orderProfit, orderProfit) ||
                other.orderProfit == orderProfit) &&
            (identical(other.profitShare, profitShare) ||
                other.profitShare == profitShare) &&
            (identical(other.feeSaved, feeSaved) ||
                other.feeSaved == feeSaved) &&
            (identical(other.myEffectiveFeeRate, myEffectiveFeeRate) ||
                other.myEffectiveFeeRate == myEffectiveFeeRate) &&
            (identical(other.otherExchangeFeeRate, otherExchangeFeeRate) ||
                other.otherExchangeFeeRate == otherExchangeFeeRate) &&
            (identical(other.cumulativeFeeSavings, cumulativeFeeSavings) ||
                other.cumulativeFeeSavings == cumulativeFeeSavings));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderProfit, profitShare,
      feeSaved, myEffectiveFeeRate, otherExchangeFeeRate, cumulativeFeeSavings);

  @override
  String toString() {
    return 'TransactionHistoryDetailState(orderProfit: $orderProfit, profitShare: $profitShare, feeSaved: $feeSaved, myEffectiveFeeRate: $myEffectiveFeeRate, otherExchangeFeeRate: $otherExchangeFeeRate, cumulativeFeeSavings: $cumulativeFeeSavings)';
  }
}

/// @nodoc
abstract mixin class $TransactionHistoryDetailStateCopyWith<$Res> {
  factory $TransactionHistoryDetailStateCopyWith(
          TransactionHistoryDetailState value,
          $Res Function(TransactionHistoryDetailState) _then) =
      _$TransactionHistoryDetailStateCopyWithImpl;
  @useResult
  $Res call(
      {String orderProfit,
      String profitShare,
      String feeSaved,
      String myEffectiveFeeRate,
      String otherExchangeFeeRate,
      String cumulativeFeeSavings});
}

/// @nodoc
class _$TransactionHistoryDetailStateCopyWithImpl<$Res>
    implements $TransactionHistoryDetailStateCopyWith<$Res> {
  _$TransactionHistoryDetailStateCopyWithImpl(this._self, this._then);

  final TransactionHistoryDetailState _self;
  final $Res Function(TransactionHistoryDetailState) _then;

  /// Create a copy of TransactionHistoryDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderProfit = null,
    Object? profitShare = null,
    Object? feeSaved = null,
    Object? myEffectiveFeeRate = null,
    Object? otherExchangeFeeRate = null,
    Object? cumulativeFeeSavings = null,
  }) {
    return _then(_self.copyWith(
      orderProfit: null == orderProfit
          ? _self.orderProfit
          : orderProfit // ignore: cast_nullable_to_non_nullable
              as String,
      profitShare: null == profitShare
          ? _self.profitShare
          : profitShare // ignore: cast_nullable_to_non_nullable
              as String,
      feeSaved: null == feeSaved
          ? _self.feeSaved
          : feeSaved // ignore: cast_nullable_to_non_nullable
              as String,
      myEffectiveFeeRate: null == myEffectiveFeeRate
          ? _self.myEffectiveFeeRate
          : myEffectiveFeeRate // ignore: cast_nullable_to_non_nullable
              as String,
      otherExchangeFeeRate: null == otherExchangeFeeRate
          ? _self.otherExchangeFeeRate
          : otherExchangeFeeRate // ignore: cast_nullable_to_non_nullable
              as String,
      cumulativeFeeSavings: null == cumulativeFeeSavings
          ? _self.cumulativeFeeSavings
          : cumulativeFeeSavings // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [TransactionHistoryDetailState].
extension TransactionHistoryDetailStatePatterns
    on TransactionHistoryDetailState {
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
    TResult Function(_TransactionHistoryDetailState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryDetailState() when $default != null:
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
    TResult Function(_TransactionHistoryDetailState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryDetailState():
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
    TResult? Function(_TransactionHistoryDetailState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryDetailState() when $default != null:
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
            String orderProfit,
            String profitShare,
            String feeSaved,
            String myEffectiveFeeRate,
            String otherExchangeFeeRate,
            String cumulativeFeeSavings)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryDetailState() when $default != null:
        return $default(
            _that.orderProfit,
            _that.profitShare,
            _that.feeSaved,
            _that.myEffectiveFeeRate,
            _that.otherExchangeFeeRate,
            _that.cumulativeFeeSavings);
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
            String orderProfit,
            String profitShare,
            String feeSaved,
            String myEffectiveFeeRate,
            String otherExchangeFeeRate,
            String cumulativeFeeSavings)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryDetailState():
        return $default(
            _that.orderProfit,
            _that.profitShare,
            _that.feeSaved,
            _that.myEffectiveFeeRate,
            _that.otherExchangeFeeRate,
            _that.cumulativeFeeSavings);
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
            String orderProfit,
            String profitShare,
            String feeSaved,
            String myEffectiveFeeRate,
            String otherExchangeFeeRate,
            String cumulativeFeeSavings)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionHistoryDetailState() when $default != null:
        return $default(
            _that.orderProfit,
            _that.profitShare,
            _that.feeSaved,
            _that.myEffectiveFeeRate,
            _that.otherExchangeFeeRate,
            _that.cumulativeFeeSavings);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TransactionHistoryDetailState implements TransactionHistoryDetailState {
  const _TransactionHistoryDetailState(
      {required this.orderProfit,
      required this.profitShare,
      required this.feeSaved,
      required this.myEffectiveFeeRate,
      required this.otherExchangeFeeRate,
      required this.cumulativeFeeSavings});

  @override
  final String orderProfit;
  @override
  final String profitShare;
  @override
  final String feeSaved;
  @override
  final String myEffectiveFeeRate;
  @override
  final String otherExchangeFeeRate;
  @override
  final String cumulativeFeeSavings;

  /// Create a copy of TransactionHistoryDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransactionHistoryDetailStateCopyWith<_TransactionHistoryDetailState>
      get copyWith => __$TransactionHistoryDetailStateCopyWithImpl<
          _TransactionHistoryDetailState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransactionHistoryDetailState &&
            (identical(other.orderProfit, orderProfit) ||
                other.orderProfit == orderProfit) &&
            (identical(other.profitShare, profitShare) ||
                other.profitShare == profitShare) &&
            (identical(other.feeSaved, feeSaved) ||
                other.feeSaved == feeSaved) &&
            (identical(other.myEffectiveFeeRate, myEffectiveFeeRate) ||
                other.myEffectiveFeeRate == myEffectiveFeeRate) &&
            (identical(other.otherExchangeFeeRate, otherExchangeFeeRate) ||
                other.otherExchangeFeeRate == otherExchangeFeeRate) &&
            (identical(other.cumulativeFeeSavings, cumulativeFeeSavings) ||
                other.cumulativeFeeSavings == cumulativeFeeSavings));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderProfit, profitShare,
      feeSaved, myEffectiveFeeRate, otherExchangeFeeRate, cumulativeFeeSavings);

  @override
  String toString() {
    return 'TransactionHistoryDetailState(orderProfit: $orderProfit, profitShare: $profitShare, feeSaved: $feeSaved, myEffectiveFeeRate: $myEffectiveFeeRate, otherExchangeFeeRate: $otherExchangeFeeRate, cumulativeFeeSavings: $cumulativeFeeSavings)';
  }
}

/// @nodoc
abstract mixin class _$TransactionHistoryDetailStateCopyWith<$Res>
    implements $TransactionHistoryDetailStateCopyWith<$Res> {
  factory _$TransactionHistoryDetailStateCopyWith(
          _TransactionHistoryDetailState value,
          $Res Function(_TransactionHistoryDetailState) _then) =
      __$TransactionHistoryDetailStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String orderProfit,
      String profitShare,
      String feeSaved,
      String myEffectiveFeeRate,
      String otherExchangeFeeRate,
      String cumulativeFeeSavings});
}

/// @nodoc
class __$TransactionHistoryDetailStateCopyWithImpl<$Res>
    implements _$TransactionHistoryDetailStateCopyWith<$Res> {
  __$TransactionHistoryDetailStateCopyWithImpl(this._self, this._then);

  final _TransactionHistoryDetailState _self;
  final $Res Function(_TransactionHistoryDetailState) _then;

  /// Create a copy of TransactionHistoryDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderProfit = null,
    Object? profitShare = null,
    Object? feeSaved = null,
    Object? myEffectiveFeeRate = null,
    Object? otherExchangeFeeRate = null,
    Object? cumulativeFeeSavings = null,
  }) {
    return _then(_TransactionHistoryDetailState(
      orderProfit: null == orderProfit
          ? _self.orderProfit
          : orderProfit // ignore: cast_nullable_to_non_nullable
              as String,
      profitShare: null == profitShare
          ? _self.profitShare
          : profitShare // ignore: cast_nullable_to_non_nullable
              as String,
      feeSaved: null == feeSaved
          ? _self.feeSaved
          : feeSaved // ignore: cast_nullable_to_non_nullable
              as String,
      myEffectiveFeeRate: null == myEffectiveFeeRate
          ? _self.myEffectiveFeeRate
          : myEffectiveFeeRate // ignore: cast_nullable_to_non_nullable
              as String,
      otherExchangeFeeRate: null == otherExchangeFeeRate
          ? _self.otherExchangeFeeRate
          : otherExchangeFeeRate // ignore: cast_nullable_to_non_nullable
              as String,
      cumulativeFeeSavings: null == cumulativeFeeSavings
          ? _self.cumulativeFeeSavings
          : cumulativeFeeSavings // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
