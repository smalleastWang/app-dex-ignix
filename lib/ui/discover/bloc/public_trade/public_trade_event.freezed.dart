// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_trade_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicTradeEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PublicTradeEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PublicTradeEvent()';
  }
}

/// @nodoc
class $PublicTradeEventCopyWith<$Res> {
  $PublicTradeEventCopyWith(
      PublicTradeEvent _, $Res Function(PublicTradeEvent) __);
}

/// Adds pattern-matching-related methods to [PublicTradeEvent].
extension PublicTradeEventPatterns on PublicTradeEvent {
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
    TResult Function(Initialize value)? initialize,
    TResult Function(PublicTradeUpdated value)? publicTradeUpdated,
    TResult Function(ReloadPublicTrade value)? reloadPublicTrade,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case PublicTradeUpdated() when publicTradeUpdated != null:
        return publicTradeUpdated(_that);
      case ReloadPublicTrade() when reloadPublicTrade != null:
        return reloadPublicTrade(_that);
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
    required TResult Function(Initialize value) initialize,
    required TResult Function(PublicTradeUpdated value) publicTradeUpdated,
    required TResult Function(ReloadPublicTrade value) reloadPublicTrade,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case PublicTradeUpdated():
        return publicTradeUpdated(_that);
      case ReloadPublicTrade():
        return reloadPublicTrade(_that);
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
    TResult? Function(Initialize value)? initialize,
    TResult? Function(PublicTradeUpdated value)? publicTradeUpdated,
    TResult? Function(ReloadPublicTrade value)? reloadPublicTrade,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case PublicTradeUpdated() when publicTradeUpdated != null:
        return publicTradeUpdated(_that);
      case ReloadPublicTrade() when reloadPublicTrade != null:
        return reloadPublicTrade(_that);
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
    TResult Function()? initialize,
    TResult Function(List<PublicTradeItem> trades)? publicTradeUpdated,
    TResult Function()? reloadPublicTrade,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize();
      case PublicTradeUpdated() when publicTradeUpdated != null:
        return publicTradeUpdated(_that.trades);
      case ReloadPublicTrade() when reloadPublicTrade != null:
        return reloadPublicTrade();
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
    required TResult Function() initialize,
    required TResult Function(List<PublicTradeItem> trades) publicTradeUpdated,
    required TResult Function() reloadPublicTrade,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize();
      case PublicTradeUpdated():
        return publicTradeUpdated(_that.trades);
      case ReloadPublicTrade():
        return reloadPublicTrade();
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
    TResult? Function()? initialize,
    TResult? Function(List<PublicTradeItem> trades)? publicTradeUpdated,
    TResult? Function()? reloadPublicTrade,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize();
      case PublicTradeUpdated() when publicTradeUpdated != null:
        return publicTradeUpdated(_that.trades);
      case ReloadPublicTrade() when reloadPublicTrade != null:
        return reloadPublicTrade();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements PublicTradeEvent {
  const Initialize();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initialize);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PublicTradeEvent.initialize()';
  }
}

/// @nodoc

class PublicTradeUpdated implements PublicTradeEvent {
  const PublicTradeUpdated(final List<PublicTradeItem> trades)
      : _trades = trades;

  final List<PublicTradeItem> _trades;
  List<PublicTradeItem> get trades {
    if (_trades is EqualUnmodifiableListView) return _trades;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trades);
  }

  /// Create a copy of PublicTradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicTradeUpdatedCopyWith<PublicTradeUpdated> get copyWith =>
      _$PublicTradeUpdatedCopyWithImpl<PublicTradeUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicTradeUpdated &&
            const DeepCollectionEquality().equals(other._trades, _trades));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_trades));

  @override
  String toString() {
    return 'PublicTradeEvent.publicTradeUpdated(trades: $trades)';
  }
}

/// @nodoc
abstract mixin class $PublicTradeUpdatedCopyWith<$Res>
    implements $PublicTradeEventCopyWith<$Res> {
  factory $PublicTradeUpdatedCopyWith(
          PublicTradeUpdated value, $Res Function(PublicTradeUpdated) _then) =
      _$PublicTradeUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PublicTradeItem> trades});
}

/// @nodoc
class _$PublicTradeUpdatedCopyWithImpl<$Res>
    implements $PublicTradeUpdatedCopyWith<$Res> {
  _$PublicTradeUpdatedCopyWithImpl(this._self, this._then);

  final PublicTradeUpdated _self;
  final $Res Function(PublicTradeUpdated) _then;

  /// Create a copy of PublicTradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? trades = null,
  }) {
    return _then(PublicTradeUpdated(
      null == trades
          ? _self._trades
          : trades // ignore: cast_nullable_to_non_nullable
              as List<PublicTradeItem>,
    ));
  }
}

/// @nodoc

class ReloadPublicTrade implements PublicTradeEvent {
  const ReloadPublicTrade();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReloadPublicTrade);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PublicTradeEvent.reloadPublicTrade()';
  }
}

// dart format on
