// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_line_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NetworkLineState {
  String get url;
  int get index;
  List<String> get list;
  List<String> get delayList;
  bool get isAutoSwitched;

  /// Create a copy of NetworkLineState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetworkLineStateCopyWith<NetworkLineState> get copyWith =>
      _$NetworkLineStateCopyWithImpl<NetworkLineState>(
          this as NetworkLineState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetworkLineState &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.index, index) || other.index == index) &&
            const DeepCollectionEquality().equals(other.list, list) &&
            const DeepCollectionEquality().equals(other.delayList, delayList) &&
            (identical(other.isAutoSwitched, isAutoSwitched) ||
                other.isAutoSwitched == isAutoSwitched));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      url,
      index,
      const DeepCollectionEquality().hash(list),
      const DeepCollectionEquality().hash(delayList),
      isAutoSwitched);

  @override
  String toString() {
    return 'NetworkLineState(url: $url, index: $index, list: $list, delayList: $delayList, isAutoSwitched: $isAutoSwitched)';
  }
}

/// @nodoc
abstract mixin class $NetworkLineStateCopyWith<$Res> {
  factory $NetworkLineStateCopyWith(
          NetworkLineState value, $Res Function(NetworkLineState) _then) =
      _$NetworkLineStateCopyWithImpl;
  @useResult
  $Res call(
      {String url,
      int index,
      List<String> list,
      List<String> delayList,
      bool isAutoSwitched});
}

/// @nodoc
class _$NetworkLineStateCopyWithImpl<$Res>
    implements $NetworkLineStateCopyWith<$Res> {
  _$NetworkLineStateCopyWithImpl(this._self, this._then);

  final NetworkLineState _self;
  final $Res Function(NetworkLineState) _then;

  /// Create a copy of NetworkLineState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? index = null,
    Object? list = null,
    Object? delayList = null,
    Object? isAutoSwitched = null,
  }) {
    return _then(_self.copyWith(
      url: null == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      index: null == index
          ? _self.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      list: null == list
          ? _self.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<String>,
      delayList: null == delayList
          ? _self.delayList
          : delayList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isAutoSwitched: null == isAutoSwitched
          ? _self.isAutoSwitched
          : isAutoSwitched // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [NetworkLineState].
extension NetworkLineStatePatterns on NetworkLineState {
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
    TResult Function(_NetworkLineState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetworkLineState() when $default != null:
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
    TResult Function(_NetworkLineState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkLineState():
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
    TResult? Function(_NetworkLineState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkLineState() when $default != null:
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
    TResult Function(String url, int index, List<String> list,
            List<String> delayList, bool isAutoSwitched)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetworkLineState() when $default != null:
        return $default(_that.url, _that.index, _that.list, _that.delayList,
            _that.isAutoSwitched);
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
    TResult Function(String url, int index, List<String> list,
            List<String> delayList, bool isAutoSwitched)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkLineState():
        return $default(_that.url, _that.index, _that.list, _that.delayList,
            _that.isAutoSwitched);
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
    TResult? Function(String url, int index, List<String> list,
            List<String> delayList, bool isAutoSwitched)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkLineState() when $default != null:
        return $default(_that.url, _that.index, _that.list, _that.delayList,
            _that.isAutoSwitched);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _NetworkLineState implements NetworkLineState {
  const _NetworkLineState(
      {this.url = "",
      this.index = 1,
      final List<String> list = const [],
      final List<String> delayList = const [],
      this.isAutoSwitched = false})
      : _list = list,
        _delayList = delayList;

  @override
  @JsonKey()
  final String url;
  @override
  @JsonKey()
  final int index;
  final List<String> _list;
  @override
  @JsonKey()
  List<String> get list {
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_list);
  }

  final List<String> _delayList;
  @override
  @JsonKey()
  List<String> get delayList {
    if (_delayList is EqualUnmodifiableListView) return _delayList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_delayList);
  }

  @override
  @JsonKey()
  final bool isAutoSwitched;

  /// Create a copy of NetworkLineState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NetworkLineStateCopyWith<_NetworkLineState> get copyWith =>
      __$NetworkLineStateCopyWithImpl<_NetworkLineState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NetworkLineState &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.index, index) || other.index == index) &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            const DeepCollectionEquality()
                .equals(other._delayList, _delayList) &&
            (identical(other.isAutoSwitched, isAutoSwitched) ||
                other.isAutoSwitched == isAutoSwitched));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      url,
      index,
      const DeepCollectionEquality().hash(_list),
      const DeepCollectionEquality().hash(_delayList),
      isAutoSwitched);

  @override
  String toString() {
    return 'NetworkLineState(url: $url, index: $index, list: $list, delayList: $delayList, isAutoSwitched: $isAutoSwitched)';
  }
}

/// @nodoc
abstract mixin class _$NetworkLineStateCopyWith<$Res>
    implements $NetworkLineStateCopyWith<$Res> {
  factory _$NetworkLineStateCopyWith(
          _NetworkLineState value, $Res Function(_NetworkLineState) _then) =
      __$NetworkLineStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String url,
      int index,
      List<String> list,
      List<String> delayList,
      bool isAutoSwitched});
}

/// @nodoc
class __$NetworkLineStateCopyWithImpl<$Res>
    implements _$NetworkLineStateCopyWith<$Res> {
  __$NetworkLineStateCopyWithImpl(this._self, this._then);

  final _NetworkLineState _self;
  final $Res Function(_NetworkLineState) _then;

  /// Create a copy of NetworkLineState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? url = null,
    Object? index = null,
    Object? list = null,
    Object? delayList = null,
    Object? isAutoSwitched = null,
  }) {
    return _then(_NetworkLineState(
      url: null == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      index: null == index
          ? _self.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      list: null == list
          ? _self._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<String>,
      delayList: null == delayList
          ? _self._delayList
          : delayList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isAutoSwitched: null == isAutoSwitched
          ? _self.isAutoSwitched
          : isAutoSwitched // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
