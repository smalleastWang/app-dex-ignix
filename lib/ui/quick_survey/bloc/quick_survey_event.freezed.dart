// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_survey_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuickSurveyEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is QuickSurveyEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'QuickSurveyEvent()';
  }
}

/// @nodoc
class $QuickSurveyEventCopyWith<$Res> {
  $QuickSurveyEventCopyWith(
      QuickSurveyEvent _, $Res Function(QuickSurveyEvent) __);
}

/// Adds pattern-matching-related methods to [QuickSurveyEvent].
extension QuickSurveyEventPatterns on QuickSurveyEvent {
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
    TResult Function(InitializeQuickSurvey value)? initialize,
    TResult Function(ValidateQ1 value)? validateQ1,
    TResult Function(ValidateQ2 value)? validateQ2,
    TResult Function(ValidateQ3 value)? validateQ3,
    TResult Function(Validate value)? validate,
    TResult Function(Submit value)? submit,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InitializeQuickSurvey() when initialize != null:
        return initialize(_that);
      case ValidateQ1() when validateQ1 != null:
        return validateQ1(_that);
      case ValidateQ2() when validateQ2 != null:
        return validateQ2(_that);
      case ValidateQ3() when validateQ3 != null:
        return validateQ3(_that);
      case Validate() when validate != null:
        return validate(_that);
      case Submit() when submit != null:
        return submit(_that);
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
    required TResult Function(InitializeQuickSurvey value) initialize,
    required TResult Function(ValidateQ1 value) validateQ1,
    required TResult Function(ValidateQ2 value) validateQ2,
    required TResult Function(ValidateQ3 value) validateQ3,
    required TResult Function(Validate value) validate,
    required TResult Function(Submit value) submit,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeQuickSurvey():
        return initialize(_that);
      case ValidateQ1():
        return validateQ1(_that);
      case ValidateQ2():
        return validateQ2(_that);
      case ValidateQ3():
        return validateQ3(_that);
      case Validate():
        return validate(_that);
      case Submit():
        return submit(_that);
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
    TResult? Function(InitializeQuickSurvey value)? initialize,
    TResult? Function(ValidateQ1 value)? validateQ1,
    TResult? Function(ValidateQ2 value)? validateQ2,
    TResult? Function(ValidateQ3 value)? validateQ3,
    TResult? Function(Validate value)? validate,
    TResult? Function(Submit value)? submit,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeQuickSurvey() when initialize != null:
        return initialize(_that);
      case ValidateQ1() when validateQ1 != null:
        return validateQ1(_that);
      case ValidateQ2() when validateQ2 != null:
        return validateQ2(_that);
      case ValidateQ3() when validateQ3 != null:
        return validateQ3(_that);
      case Validate() when validate != null:
        return validate(_that);
      case Submit() when submit != null:
        return submit(_that);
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
    TResult Function(String q1, String? other)? validateQ1,
    TResult Function(String q2)? validateQ2,
    TResult Function(String q3)? validateQ3,
    TResult Function()? validate,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InitializeQuickSurvey() when initialize != null:
        return initialize();
      case ValidateQ1() when validateQ1 != null:
        return validateQ1(_that.q1, _that.other);
      case ValidateQ2() when validateQ2 != null:
        return validateQ2(_that.q2);
      case ValidateQ3() when validateQ3 != null:
        return validateQ3(_that.q3);
      case Validate() when validate != null:
        return validate();
      case Submit() when submit != null:
        return submit();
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
    required TResult Function(String q1, String? other) validateQ1,
    required TResult Function(String q2) validateQ2,
    required TResult Function(String q3) validateQ3,
    required TResult Function() validate,
    required TResult Function() submit,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeQuickSurvey():
        return initialize();
      case ValidateQ1():
        return validateQ1(_that.q1, _that.other);
      case ValidateQ2():
        return validateQ2(_that.q2);
      case ValidateQ3():
        return validateQ3(_that.q3);
      case Validate():
        return validate();
      case Submit():
        return submit();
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
    TResult? Function(String q1, String? other)? validateQ1,
    TResult? Function(String q2)? validateQ2,
    TResult? Function(String q3)? validateQ3,
    TResult? Function()? validate,
    TResult? Function()? submit,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeQuickSurvey() when initialize != null:
        return initialize();
      case ValidateQ1() when validateQ1 != null:
        return validateQ1(_that.q1, _that.other);
      case ValidateQ2() when validateQ2 != null:
        return validateQ2(_that.q2);
      case ValidateQ3() when validateQ3 != null:
        return validateQ3(_that.q3);
      case Validate() when validate != null:
        return validate();
      case Submit() when submit != null:
        return submit();
      case _:
        return null;
    }
  }
}

/// @nodoc

class InitializeQuickSurvey implements QuickSurveyEvent {
  const InitializeQuickSurvey();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InitializeQuickSurvey);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'QuickSurveyEvent.initialize()';
  }
}

/// @nodoc

class ValidateQ1 implements QuickSurveyEvent {
  const ValidateQ1({required this.q1, this.other});

  final String q1;
  final String? other;

  /// Create a copy of QuickSurveyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateQ1CopyWith<ValidateQ1> get copyWith =>
      _$ValidateQ1CopyWithImpl<ValidateQ1>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateQ1 &&
            (identical(other.q1, q1) || other.q1 == q1) &&
            (identical(other.other, this.other) || other.other == this.other));
  }

  @override
  int get hashCode => Object.hash(runtimeType, q1, other);

  @override
  String toString() {
    return 'QuickSurveyEvent.validateQ1(q1: $q1, other: $other)';
  }
}

/// @nodoc
abstract mixin class $ValidateQ1CopyWith<$Res>
    implements $QuickSurveyEventCopyWith<$Res> {
  factory $ValidateQ1CopyWith(
          ValidateQ1 value, $Res Function(ValidateQ1) _then) =
      _$ValidateQ1CopyWithImpl;
  @useResult
  $Res call({String q1, String? other});
}

/// @nodoc
class _$ValidateQ1CopyWithImpl<$Res> implements $ValidateQ1CopyWith<$Res> {
  _$ValidateQ1CopyWithImpl(this._self, this._then);

  final ValidateQ1 _self;
  final $Res Function(ValidateQ1) _then;

  /// Create a copy of QuickSurveyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? q1 = null,
    Object? other = freezed,
  }) {
    return _then(ValidateQ1(
      q1: null == q1
          ? _self.q1
          : q1 // ignore: cast_nullable_to_non_nullable
              as String,
      other: freezed == other
          ? _self.other
          : other // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class ValidateQ2 implements QuickSurveyEvent {
  const ValidateQ2({required this.q2});

  final String q2;

  /// Create a copy of QuickSurveyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateQ2CopyWith<ValidateQ2> get copyWith =>
      _$ValidateQ2CopyWithImpl<ValidateQ2>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateQ2 &&
            (identical(other.q2, q2) || other.q2 == q2));
  }

  @override
  int get hashCode => Object.hash(runtimeType, q2);

  @override
  String toString() {
    return 'QuickSurveyEvent.validateQ2(q2: $q2)';
  }
}

/// @nodoc
abstract mixin class $ValidateQ2CopyWith<$Res>
    implements $QuickSurveyEventCopyWith<$Res> {
  factory $ValidateQ2CopyWith(
          ValidateQ2 value, $Res Function(ValidateQ2) _then) =
      _$ValidateQ2CopyWithImpl;
  @useResult
  $Res call({String q2});
}

/// @nodoc
class _$ValidateQ2CopyWithImpl<$Res> implements $ValidateQ2CopyWith<$Res> {
  _$ValidateQ2CopyWithImpl(this._self, this._then);

  final ValidateQ2 _self;
  final $Res Function(ValidateQ2) _then;

  /// Create a copy of QuickSurveyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? q2 = null,
  }) {
    return _then(ValidateQ2(
      q2: null == q2
          ? _self.q2
          : q2 // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ValidateQ3 implements QuickSurveyEvent {
  const ValidateQ3({required this.q3});

  final String q3;

  /// Create a copy of QuickSurveyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateQ3CopyWith<ValidateQ3> get copyWith =>
      _$ValidateQ3CopyWithImpl<ValidateQ3>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateQ3 &&
            (identical(other.q3, q3) || other.q3 == q3));
  }

  @override
  int get hashCode => Object.hash(runtimeType, q3);

  @override
  String toString() {
    return 'QuickSurveyEvent.validateQ3(q3: $q3)';
  }
}

/// @nodoc
abstract mixin class $ValidateQ3CopyWith<$Res>
    implements $QuickSurveyEventCopyWith<$Res> {
  factory $ValidateQ3CopyWith(
          ValidateQ3 value, $Res Function(ValidateQ3) _then) =
      _$ValidateQ3CopyWithImpl;
  @useResult
  $Res call({String q3});
}

/// @nodoc
class _$ValidateQ3CopyWithImpl<$Res> implements $ValidateQ3CopyWith<$Res> {
  _$ValidateQ3CopyWithImpl(this._self, this._then);

  final ValidateQ3 _self;
  final $Res Function(ValidateQ3) _then;

  /// Create a copy of QuickSurveyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? q3 = null,
  }) {
    return _then(ValidateQ3(
      q3: null == q3
          ? _self.q3
          : q3 // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Validate implements QuickSurveyEvent {
  const Validate();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Validate);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'QuickSurveyEvent.validate()';
  }
}

/// @nodoc

class Submit implements QuickSurveyEvent {
  const Submit();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Submit);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'QuickSurveyEvent.submit()';
  }
}

// dart format on
