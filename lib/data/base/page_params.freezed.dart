// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'page_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PageParams {
  @JsonKey(name: 'page_number')
  int get pageNumber;
  @JsonKey(name: 'page_size')
  int get pageSize;

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PageParamsCopyWith<PageParams> get copyWith =>
      _$PageParamsCopyWithImpl<PageParams>(this as PageParams, _$identity);

  /// Serializes this PageParams to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PageParams &&
            (identical(other.pageNumber, pageNumber) ||
                other.pageNumber == pageNumber) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pageNumber, pageSize);

  @override
  String toString() {
    return 'PageParams(pageNumber: $pageNumber, pageSize: $pageSize)';
  }
}

/// @nodoc
abstract mixin class $PageParamsCopyWith<$Res> {
  factory $PageParamsCopyWith(
          PageParams value, $Res Function(PageParams) _then) =
      _$PageParamsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'page_number') int pageNumber,
      @JsonKey(name: 'page_size') int pageSize});
}

/// @nodoc
class _$PageParamsCopyWithImpl<$Res> implements $PageParamsCopyWith<$Res> {
  _$PageParamsCopyWithImpl(this._self, this._then);

  final PageParams _self;
  final $Res Function(PageParams) _then;

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageNumber = null,
    Object? pageSize = null,
  }) {
    return _then(_self.copyWith(
      pageNumber: null == pageNumber
          ? _self.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [PageParams].
extension PageParamsPatterns on PageParams {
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
    TResult Function(_PageParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PageParams() when $default != null:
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
    TResult Function(_PageParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PageParams():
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
    TResult? Function(_PageParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PageParams() when $default != null:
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
    TResult Function(@JsonKey(name: 'page_number') int pageNumber,
            @JsonKey(name: 'page_size') int pageSize)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PageParams() when $default != null:
        return $default(_that.pageNumber, _that.pageSize);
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
    TResult Function(@JsonKey(name: 'page_number') int pageNumber,
            @JsonKey(name: 'page_size') int pageSize)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PageParams():
        return $default(_that.pageNumber, _that.pageSize);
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
    TResult? Function(@JsonKey(name: 'page_number') int pageNumber,
            @JsonKey(name: 'page_size') int pageSize)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PageParams() when $default != null:
        return $default(_that.pageNumber, _that.pageSize);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PageParams implements PageParams {
  const _PageParams(
      {@JsonKey(name: 'page_number') this.pageNumber = 1,
      @JsonKey(name: 'page_size') this.pageSize = 10});
  factory _PageParams.fromJson(Map<String, dynamic> json) =>
      _$PageParamsFromJson(json);

  @override
  @JsonKey(name: 'page_number')
  final int pageNumber;
  @override
  @JsonKey(name: 'page_size')
  final int pageSize;

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PageParamsCopyWith<_PageParams> get copyWith =>
      __$PageParamsCopyWithImpl<_PageParams>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PageParamsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PageParams &&
            (identical(other.pageNumber, pageNumber) ||
                other.pageNumber == pageNumber) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pageNumber, pageSize);

  @override
  String toString() {
    return 'PageParams(pageNumber: $pageNumber, pageSize: $pageSize)';
  }
}

/// @nodoc
abstract mixin class _$PageParamsCopyWith<$Res>
    implements $PageParamsCopyWith<$Res> {
  factory _$PageParamsCopyWith(
          _PageParams value, $Res Function(_PageParams) _then) =
      __$PageParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'page_number') int pageNumber,
      @JsonKey(name: 'page_size') int pageSize});
}

/// @nodoc
class __$PageParamsCopyWithImpl<$Res> implements _$PageParamsCopyWith<$Res> {
  __$PageParamsCopyWithImpl(this._self, this._then);

  final _PageParams _self;
  final $Res Function(_PageParams) _then;

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pageNumber = null,
    Object? pageSize = null,
  }) {
    return _then(_PageParams(
      pageNumber: null == pageNumber
          ? _self.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
