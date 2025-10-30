// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_history_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransactionHistoryEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TransactionHistoryEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TransactionHistoryEvent()';
  }
}

/// @nodoc
class $TransactionHistoryEventCopyWith<$Res> {
  $TransactionHistoryEventCopyWith(
      TransactionHistoryEvent _, $Res Function(TransactionHistoryEvent) __);
}

/// Adds pattern-matching-related methods to [TransactionHistoryEvent].
extension TransactionHistoryEventPatterns on TransactionHistoryEvent {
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
    TResult Function(LoadInitial value)? loadInitial,
    TResult Function(LoadMore value)? loadMore,
    TResult Function(Refresh value)? refresh,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadInitial() when loadInitial != null:
        return loadInitial(_that);
      case LoadMore() when loadMore != null:
        return loadMore(_that);
      case Refresh() when refresh != null:
        return refresh(_that);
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
    required TResult Function(LoadInitial value) loadInitial,
    required TResult Function(LoadMore value) loadMore,
    required TResult Function(Refresh value) refresh,
  }) {
    final _that = this;
    switch (_that) {
      case LoadInitial():
        return loadInitial(_that);
      case LoadMore():
        return loadMore(_that);
      case Refresh():
        return refresh(_that);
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
    TResult? Function(LoadInitial value)? loadInitial,
    TResult? Function(LoadMore value)? loadMore,
    TResult? Function(Refresh value)? refresh,
  }) {
    final _that = this;
    switch (_that) {
      case LoadInitial() when loadInitial != null:
        return loadInitial(_that);
      case LoadMore() when loadMore != null:
        return loadMore(_that);
      case Refresh() when refresh != null:
        return refresh(_that);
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
    TResult Function()? loadInitial,
    TResult Function()? loadMore,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadInitial() when loadInitial != null:
        return loadInitial();
      case LoadMore() when loadMore != null:
        return loadMore();
      case Refresh() when refresh != null:
        return refresh();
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
    required TResult Function() loadInitial,
    required TResult Function() loadMore,
    required TResult Function() refresh,
  }) {
    final _that = this;
    switch (_that) {
      case LoadInitial():
        return loadInitial();
      case LoadMore():
        return loadMore();
      case Refresh():
        return refresh();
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
    TResult? Function()? loadInitial,
    TResult? Function()? loadMore,
    TResult? Function()? refresh,
  }) {
    final _that = this;
    switch (_that) {
      case LoadInitial() when loadInitial != null:
        return loadInitial();
      case LoadMore() when loadMore != null:
        return loadMore();
      case Refresh() when refresh != null:
        return refresh();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadInitial implements TransactionHistoryEvent {
  const LoadInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TransactionHistoryEvent.loadInitial()';
  }
}

/// @nodoc

class LoadMore implements TransactionHistoryEvent {
  const LoadMore();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadMore);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TransactionHistoryEvent.loadMore()';
  }
}

/// @nodoc

class Refresh implements TransactionHistoryEvent {
  const Refresh();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Refresh);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TransactionHistoryEvent.refresh()';
  }
}

// dart format on
