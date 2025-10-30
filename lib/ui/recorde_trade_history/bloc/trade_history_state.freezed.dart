// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trade_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TradeHistoryState {
  bool get isLoading;
  bool get isLoadingMore;
  List<TradeHistoryItem> get items;
  bool get hasReachedMax;
  int get currentPage;
  String? get errorMessage;

  /// Create a copy of TradeHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TradeHistoryStateCopyWith<TradeHistoryState> get copyWith =>
      _$TradeHistoryStateCopyWithImpl<TradeHistoryState>(
          this as TradeHistoryState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TradeHistoryState &&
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
    return 'TradeHistoryState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, items: $items, hasReachedMax: $hasReachedMax, currentPage: $currentPage, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $TradeHistoryStateCopyWith<$Res> {
  factory $TradeHistoryStateCopyWith(
          TradeHistoryState value, $Res Function(TradeHistoryState) _then) =
      _$TradeHistoryStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool isLoadingMore,
      List<TradeHistoryItem> items,
      bool hasReachedMax,
      int currentPage,
      String? errorMessage});
}

/// @nodoc
class _$TradeHistoryStateCopyWithImpl<$Res>
    implements $TradeHistoryStateCopyWith<$Res> {
  _$TradeHistoryStateCopyWithImpl(this._self, this._then);

  final TradeHistoryState _self;
  final $Res Function(TradeHistoryState) _then;

  /// Create a copy of TradeHistoryState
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
              as List<TradeHistoryItem>,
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

/// Adds pattern-matching-related methods to [TradeHistoryState].
extension TradeHistoryStatePatterns on TradeHistoryState {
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
    TResult Function(_TradeHistoryState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradeHistoryState() when $default != null:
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
    TResult Function(_TradeHistoryState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeHistoryState():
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
    TResult? Function(_TradeHistoryState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeHistoryState() when $default != null:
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
            List<TradeHistoryItem> items,
            bool hasReachedMax,
            int currentPage,
            String? errorMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradeHistoryState() when $default != null:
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
            List<TradeHistoryItem> items,
            bool hasReachedMax,
            int currentPage,
            String? errorMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeHistoryState():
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
            List<TradeHistoryItem> items,
            bool hasReachedMax,
            int currentPage,
            String? errorMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeHistoryState() when $default != null:
        return $default(_that.isLoading, _that.isLoadingMore, _that.items,
            _that.hasReachedMax, _that.currentPage, _that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TradeHistoryState implements TradeHistoryState {
  const _TradeHistoryState(
      {this.isLoading = false,
      this.isLoadingMore = false,
      final List<TradeHistoryItem> items = const [],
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
  final List<TradeHistoryItem> _items;
  @override
  @JsonKey()
  List<TradeHistoryItem> get items {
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

  /// Create a copy of TradeHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TradeHistoryStateCopyWith<_TradeHistoryState> get copyWith =>
      __$TradeHistoryStateCopyWithImpl<_TradeHistoryState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TradeHistoryState &&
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
    return 'TradeHistoryState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, items: $items, hasReachedMax: $hasReachedMax, currentPage: $currentPage, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class _$TradeHistoryStateCopyWith<$Res>
    implements $TradeHistoryStateCopyWith<$Res> {
  factory _$TradeHistoryStateCopyWith(
          _TradeHistoryState value, $Res Function(_TradeHistoryState) _then) =
      __$TradeHistoryStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isLoadingMore,
      List<TradeHistoryItem> items,
      bool hasReachedMax,
      int currentPage,
      String? errorMessage});
}

/// @nodoc
class __$TradeHistoryStateCopyWithImpl<$Res>
    implements _$TradeHistoryStateCopyWith<$Res> {
  __$TradeHistoryStateCopyWithImpl(this._self, this._then);

  final _TradeHistoryState _self;
  final $Res Function(_TradeHistoryState) _then;

  /// Create a copy of TradeHistoryState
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
    return _then(_TradeHistoryState(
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
              as List<TradeHistoryItem>,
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

// dart format on
