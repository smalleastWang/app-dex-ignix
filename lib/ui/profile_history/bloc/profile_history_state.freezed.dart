// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileHistoryState {
  String? get failureMessage;
  List<AssetsRecordItem> get deposits;
  List<AssetsRecordItem> get withdraws;
  List<AssetsRecordByActionsItem> get internalDeposits;
  List<AssetsRecordByActionsItem> get internalWithdraws;
  bool get hasLoadingDeposits;
  bool get hasLoadingWithdraws;
  bool get hasLoadingInternalDeposits;
  bool get hasLoadingInternalWithdraws;

  /// Create a copy of ProfileHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfileHistoryStateCopyWith<ProfileHistoryState> get copyWith =>
      _$ProfileHistoryStateCopyWithImpl<ProfileHistoryState>(
          this as ProfileHistoryState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileHistoryState &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage) &&
            const DeepCollectionEquality().equals(other.deposits, deposits) &&
            const DeepCollectionEquality().equals(other.withdraws, withdraws) &&
            const DeepCollectionEquality()
                .equals(other.internalDeposits, internalDeposits) &&
            const DeepCollectionEquality()
                .equals(other.internalWithdraws, internalWithdraws) &&
            (identical(other.hasLoadingDeposits, hasLoadingDeposits) ||
                other.hasLoadingDeposits == hasLoadingDeposits) &&
            (identical(other.hasLoadingWithdraws, hasLoadingWithdraws) ||
                other.hasLoadingWithdraws == hasLoadingWithdraws) &&
            (identical(other.hasLoadingInternalDeposits,
                    hasLoadingInternalDeposits) ||
                other.hasLoadingInternalDeposits ==
                    hasLoadingInternalDeposits) &&
            (identical(other.hasLoadingInternalWithdraws,
                    hasLoadingInternalWithdraws) ||
                other.hasLoadingInternalWithdraws ==
                    hasLoadingInternalWithdraws));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      failureMessage,
      const DeepCollectionEquality().hash(deposits),
      const DeepCollectionEquality().hash(withdraws),
      const DeepCollectionEquality().hash(internalDeposits),
      const DeepCollectionEquality().hash(internalWithdraws),
      hasLoadingDeposits,
      hasLoadingWithdraws,
      hasLoadingInternalDeposits,
      hasLoadingInternalWithdraws);

  @override
  String toString() {
    return 'ProfileHistoryState(failureMessage: $failureMessage, deposits: $deposits, withdraws: $withdraws, internalDeposits: $internalDeposits, internalWithdraws: $internalWithdraws, hasLoadingDeposits: $hasLoadingDeposits, hasLoadingWithdraws: $hasLoadingWithdraws, hasLoadingInternalDeposits: $hasLoadingInternalDeposits, hasLoadingInternalWithdraws: $hasLoadingInternalWithdraws)';
  }
}

/// @nodoc
abstract mixin class $ProfileHistoryStateCopyWith<$Res> {
  factory $ProfileHistoryStateCopyWith(
          ProfileHistoryState value, $Res Function(ProfileHistoryState) _then) =
      _$ProfileHistoryStateCopyWithImpl;
  @useResult
  $Res call(
      {String? failureMessage,
      List<AssetsRecordItem> deposits,
      List<AssetsRecordItem> withdraws,
      List<AssetsRecordByActionsItem> internalDeposits,
      List<AssetsRecordByActionsItem> internalWithdraws,
      bool hasLoadingDeposits,
      bool hasLoadingWithdraws,
      bool hasLoadingInternalDeposits,
      bool hasLoadingInternalWithdraws});
}

/// @nodoc
class _$ProfileHistoryStateCopyWithImpl<$Res>
    implements $ProfileHistoryStateCopyWith<$Res> {
  _$ProfileHistoryStateCopyWithImpl(this._self, this._then);

  final ProfileHistoryState _self;
  final $Res Function(ProfileHistoryState) _then;

  /// Create a copy of ProfileHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? failureMessage = freezed,
    Object? deposits = null,
    Object? withdraws = null,
    Object? internalDeposits = null,
    Object? internalWithdraws = null,
    Object? hasLoadingDeposits = null,
    Object? hasLoadingWithdraws = null,
    Object? hasLoadingInternalDeposits = null,
    Object? hasLoadingInternalWithdraws = null,
  }) {
    return _then(_self.copyWith(
      failureMessage: freezed == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      deposits: null == deposits
          ? _self.deposits
          : deposits // ignore: cast_nullable_to_non_nullable
              as List<AssetsRecordItem>,
      withdraws: null == withdraws
          ? _self.withdraws
          : withdraws // ignore: cast_nullable_to_non_nullable
              as List<AssetsRecordItem>,
      internalDeposits: null == internalDeposits
          ? _self.internalDeposits
          : internalDeposits // ignore: cast_nullable_to_non_nullable
              as List<AssetsRecordByActionsItem>,
      internalWithdraws: null == internalWithdraws
          ? _self.internalWithdraws
          : internalWithdraws // ignore: cast_nullable_to_non_nullable
              as List<AssetsRecordByActionsItem>,
      hasLoadingDeposits: null == hasLoadingDeposits
          ? _self.hasLoadingDeposits
          : hasLoadingDeposits // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingWithdraws: null == hasLoadingWithdraws
          ? _self.hasLoadingWithdraws
          : hasLoadingWithdraws // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingInternalDeposits: null == hasLoadingInternalDeposits
          ? _self.hasLoadingInternalDeposits
          : hasLoadingInternalDeposits // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingInternalWithdraws: null == hasLoadingInternalWithdraws
          ? _self.hasLoadingInternalWithdraws
          : hasLoadingInternalWithdraws // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProfileHistoryState].
extension ProfileHistoryStatePatterns on ProfileHistoryState {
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
    TResult Function(_ProfileHistoryState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileHistoryState() when $default != null:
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
    TResult Function(_ProfileHistoryState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileHistoryState():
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
    TResult? Function(_ProfileHistoryState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileHistoryState() when $default != null:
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
            String? failureMessage,
            List<AssetsRecordItem> deposits,
            List<AssetsRecordItem> withdraws,
            List<AssetsRecordByActionsItem> internalDeposits,
            List<AssetsRecordByActionsItem> internalWithdraws,
            bool hasLoadingDeposits,
            bool hasLoadingWithdraws,
            bool hasLoadingInternalDeposits,
            bool hasLoadingInternalWithdraws)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileHistoryState() when $default != null:
        return $default(
            _that.failureMessage,
            _that.deposits,
            _that.withdraws,
            _that.internalDeposits,
            _that.internalWithdraws,
            _that.hasLoadingDeposits,
            _that.hasLoadingWithdraws,
            _that.hasLoadingInternalDeposits,
            _that.hasLoadingInternalWithdraws);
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
            String? failureMessage,
            List<AssetsRecordItem> deposits,
            List<AssetsRecordItem> withdraws,
            List<AssetsRecordByActionsItem> internalDeposits,
            List<AssetsRecordByActionsItem> internalWithdraws,
            bool hasLoadingDeposits,
            bool hasLoadingWithdraws,
            bool hasLoadingInternalDeposits,
            bool hasLoadingInternalWithdraws)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileHistoryState():
        return $default(
            _that.failureMessage,
            _that.deposits,
            _that.withdraws,
            _that.internalDeposits,
            _that.internalWithdraws,
            _that.hasLoadingDeposits,
            _that.hasLoadingWithdraws,
            _that.hasLoadingInternalDeposits,
            _that.hasLoadingInternalWithdraws);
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
            String? failureMessage,
            List<AssetsRecordItem> deposits,
            List<AssetsRecordItem> withdraws,
            List<AssetsRecordByActionsItem> internalDeposits,
            List<AssetsRecordByActionsItem> internalWithdraws,
            bool hasLoadingDeposits,
            bool hasLoadingWithdraws,
            bool hasLoadingInternalDeposits,
            bool hasLoadingInternalWithdraws)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileHistoryState() when $default != null:
        return $default(
            _that.failureMessage,
            _that.deposits,
            _that.withdraws,
            _that.internalDeposits,
            _that.internalWithdraws,
            _that.hasLoadingDeposits,
            _that.hasLoadingWithdraws,
            _that.hasLoadingInternalDeposits,
            _that.hasLoadingInternalWithdraws);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProfileHistoryState implements ProfileHistoryState {
  const _ProfileHistoryState(
      {this.failureMessage,
      final List<AssetsRecordItem> deposits = const [],
      final List<AssetsRecordItem> withdraws = const [],
      final List<AssetsRecordByActionsItem> internalDeposits = const [],
      final List<AssetsRecordByActionsItem> internalWithdraws = const [],
      this.hasLoadingDeposits = true,
      this.hasLoadingWithdraws = true,
      this.hasLoadingInternalDeposits = true,
      this.hasLoadingInternalWithdraws = true})
      : _deposits = deposits,
        _withdraws = withdraws,
        _internalDeposits = internalDeposits,
        _internalWithdraws = internalWithdraws;

  @override
  final String? failureMessage;
  final List<AssetsRecordItem> _deposits;
  @override
  @JsonKey()
  List<AssetsRecordItem> get deposits {
    if (_deposits is EqualUnmodifiableListView) return _deposits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_deposits);
  }

  final List<AssetsRecordItem> _withdraws;
  @override
  @JsonKey()
  List<AssetsRecordItem> get withdraws {
    if (_withdraws is EqualUnmodifiableListView) return _withdraws;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_withdraws);
  }

  final List<AssetsRecordByActionsItem> _internalDeposits;
  @override
  @JsonKey()
  List<AssetsRecordByActionsItem> get internalDeposits {
    if (_internalDeposits is EqualUnmodifiableListView)
      return _internalDeposits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_internalDeposits);
  }

  final List<AssetsRecordByActionsItem> _internalWithdraws;
  @override
  @JsonKey()
  List<AssetsRecordByActionsItem> get internalWithdraws {
    if (_internalWithdraws is EqualUnmodifiableListView)
      return _internalWithdraws;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_internalWithdraws);
  }

  @override
  @JsonKey()
  final bool hasLoadingDeposits;
  @override
  @JsonKey()
  final bool hasLoadingWithdraws;
  @override
  @JsonKey()
  final bool hasLoadingInternalDeposits;
  @override
  @JsonKey()
  final bool hasLoadingInternalWithdraws;

  /// Create a copy of ProfileHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfileHistoryStateCopyWith<_ProfileHistoryState> get copyWith =>
      __$ProfileHistoryStateCopyWithImpl<_ProfileHistoryState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfileHistoryState &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage) &&
            const DeepCollectionEquality().equals(other._deposits, _deposits) &&
            const DeepCollectionEquality()
                .equals(other._withdraws, _withdraws) &&
            const DeepCollectionEquality()
                .equals(other._internalDeposits, _internalDeposits) &&
            const DeepCollectionEquality()
                .equals(other._internalWithdraws, _internalWithdraws) &&
            (identical(other.hasLoadingDeposits, hasLoadingDeposits) ||
                other.hasLoadingDeposits == hasLoadingDeposits) &&
            (identical(other.hasLoadingWithdraws, hasLoadingWithdraws) ||
                other.hasLoadingWithdraws == hasLoadingWithdraws) &&
            (identical(other.hasLoadingInternalDeposits,
                    hasLoadingInternalDeposits) ||
                other.hasLoadingInternalDeposits ==
                    hasLoadingInternalDeposits) &&
            (identical(other.hasLoadingInternalWithdraws,
                    hasLoadingInternalWithdraws) ||
                other.hasLoadingInternalWithdraws ==
                    hasLoadingInternalWithdraws));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      failureMessage,
      const DeepCollectionEquality().hash(_deposits),
      const DeepCollectionEquality().hash(_withdraws),
      const DeepCollectionEquality().hash(_internalDeposits),
      const DeepCollectionEquality().hash(_internalWithdraws),
      hasLoadingDeposits,
      hasLoadingWithdraws,
      hasLoadingInternalDeposits,
      hasLoadingInternalWithdraws);

  @override
  String toString() {
    return 'ProfileHistoryState(failureMessage: $failureMessage, deposits: $deposits, withdraws: $withdraws, internalDeposits: $internalDeposits, internalWithdraws: $internalWithdraws, hasLoadingDeposits: $hasLoadingDeposits, hasLoadingWithdraws: $hasLoadingWithdraws, hasLoadingInternalDeposits: $hasLoadingInternalDeposits, hasLoadingInternalWithdraws: $hasLoadingInternalWithdraws)';
  }
}

/// @nodoc
abstract mixin class _$ProfileHistoryStateCopyWith<$Res>
    implements $ProfileHistoryStateCopyWith<$Res> {
  factory _$ProfileHistoryStateCopyWith(_ProfileHistoryState value,
          $Res Function(_ProfileHistoryState) _then) =
      __$ProfileHistoryStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? failureMessage,
      List<AssetsRecordItem> deposits,
      List<AssetsRecordItem> withdraws,
      List<AssetsRecordByActionsItem> internalDeposits,
      List<AssetsRecordByActionsItem> internalWithdraws,
      bool hasLoadingDeposits,
      bool hasLoadingWithdraws,
      bool hasLoadingInternalDeposits,
      bool hasLoadingInternalWithdraws});
}

/// @nodoc
class __$ProfileHistoryStateCopyWithImpl<$Res>
    implements _$ProfileHistoryStateCopyWith<$Res> {
  __$ProfileHistoryStateCopyWithImpl(this._self, this._then);

  final _ProfileHistoryState _self;
  final $Res Function(_ProfileHistoryState) _then;

  /// Create a copy of ProfileHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failureMessage = freezed,
    Object? deposits = null,
    Object? withdraws = null,
    Object? internalDeposits = null,
    Object? internalWithdraws = null,
    Object? hasLoadingDeposits = null,
    Object? hasLoadingWithdraws = null,
    Object? hasLoadingInternalDeposits = null,
    Object? hasLoadingInternalWithdraws = null,
  }) {
    return _then(_ProfileHistoryState(
      failureMessage: freezed == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      deposits: null == deposits
          ? _self._deposits
          : deposits // ignore: cast_nullable_to_non_nullable
              as List<AssetsRecordItem>,
      withdraws: null == withdraws
          ? _self._withdraws
          : withdraws // ignore: cast_nullable_to_non_nullable
              as List<AssetsRecordItem>,
      internalDeposits: null == internalDeposits
          ? _self._internalDeposits
          : internalDeposits // ignore: cast_nullable_to_non_nullable
              as List<AssetsRecordByActionsItem>,
      internalWithdraws: null == internalWithdraws
          ? _self._internalWithdraws
          : internalWithdraws // ignore: cast_nullable_to_non_nullable
              as List<AssetsRecordByActionsItem>,
      hasLoadingDeposits: null == hasLoadingDeposits
          ? _self.hasLoadingDeposits
          : hasLoadingDeposits // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingWithdraws: null == hasLoadingWithdraws
          ? _self.hasLoadingWithdraws
          : hasLoadingWithdraws // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingInternalDeposits: null == hasLoadingInternalDeposits
          ? _self.hasLoadingInternalDeposits
          : hasLoadingInternalDeposits // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingInternalWithdraws: null == hasLoadingInternalWithdraws
          ? _self.hasLoadingInternalWithdraws
          : hasLoadingInternalWithdraws // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
