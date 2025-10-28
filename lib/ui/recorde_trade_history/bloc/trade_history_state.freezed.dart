// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
