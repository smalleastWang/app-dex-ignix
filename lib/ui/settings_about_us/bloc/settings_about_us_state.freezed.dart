// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_about_us_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsAboutUsState {
  String get oldVersion;
  bool get isLoading;
  String? get failureMessage;
  bool get isNew;
  PublicAppInfo get appInfo;

  /// Create a copy of SettingsAboutUsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SettingsAboutUsStateCopyWith<SettingsAboutUsState> get copyWith =>
      _$SettingsAboutUsStateCopyWithImpl<SettingsAboutUsState>(
          this as SettingsAboutUsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SettingsAboutUsState &&
            (identical(other.oldVersion, oldVersion) ||
                other.oldVersion == oldVersion) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage) &&
            (identical(other.isNew, isNew) || other.isNew == isNew) &&
            (identical(other.appInfo, appInfo) || other.appInfo == appInfo));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, oldVersion, isLoading, failureMessage, isNew, appInfo);

  @override
  String toString() {
    return 'SettingsAboutUsState(oldVersion: $oldVersion, isLoading: $isLoading, failureMessage: $failureMessage, isNew: $isNew, appInfo: $appInfo)';
  }
}

/// @nodoc
abstract mixin class $SettingsAboutUsStateCopyWith<$Res> {
  factory $SettingsAboutUsStateCopyWith(SettingsAboutUsState value,
          $Res Function(SettingsAboutUsState) _then) =
      _$SettingsAboutUsStateCopyWithImpl;
  @useResult
  $Res call(
      {String oldVersion,
      bool isLoading,
      String? failureMessage,
      bool isNew,
      PublicAppInfo appInfo});

  $PublicAppInfoCopyWith<$Res> get appInfo;
}

/// @nodoc
class _$SettingsAboutUsStateCopyWithImpl<$Res>
    implements $SettingsAboutUsStateCopyWith<$Res> {
  _$SettingsAboutUsStateCopyWithImpl(this._self, this._then);

  final SettingsAboutUsState _self;
  final $Res Function(SettingsAboutUsState) _then;

  /// Create a copy of SettingsAboutUsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? oldVersion = null,
    Object? isLoading = null,
    Object? failureMessage = freezed,
    Object? isNew = null,
    Object? appInfo = null,
  }) {
    return _then(_self.copyWith(
      oldVersion: null == oldVersion
          ? _self.oldVersion
          : oldVersion // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      failureMessage: freezed == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      isNew: null == isNew
          ? _self.isNew
          : isNew // ignore: cast_nullable_to_non_nullable
              as bool,
      appInfo: null == appInfo
          ? _self.appInfo
          : appInfo // ignore: cast_nullable_to_non_nullable
              as PublicAppInfo,
    ));
  }

  /// Create a copy of SettingsAboutUsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicAppInfoCopyWith<$Res> get appInfo {
    return $PublicAppInfoCopyWith<$Res>(_self.appInfo, (value) {
      return _then(_self.copyWith(appInfo: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SettingsAboutUsState].
extension SettingsAboutUsStatePatterns on SettingsAboutUsState {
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
    TResult Function(_SettingsAboutUsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettingsAboutUsState() when $default != null:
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
    TResult Function(_SettingsAboutUsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsAboutUsState():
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
    TResult? Function(_SettingsAboutUsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsAboutUsState() when $default != null:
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
    TResult Function(String oldVersion, bool isLoading, String? failureMessage,
            bool isNew, PublicAppInfo appInfo)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettingsAboutUsState() when $default != null:
        return $default(_that.oldVersion, _that.isLoading, _that.failureMessage,
            _that.isNew, _that.appInfo);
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
    TResult Function(String oldVersion, bool isLoading, String? failureMessage,
            bool isNew, PublicAppInfo appInfo)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsAboutUsState():
        return $default(_that.oldVersion, _that.isLoading, _that.failureMessage,
            _that.isNew, _that.appInfo);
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
    TResult? Function(String oldVersion, bool isLoading, String? failureMessage,
            bool isNew, PublicAppInfo appInfo)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsAboutUsState() when $default != null:
        return $default(_that.oldVersion, _that.isLoading, _that.failureMessage,
            _that.isNew, _that.appInfo);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SettingsAboutUsState implements SettingsAboutUsState {
  const _SettingsAboutUsState(
      {this.oldVersion = "1.0",
      this.isLoading = false,
      this.failureMessage = null,
      this.isNew = false,
      this.appInfo = const PublicAppInfo()});

  @override
  @JsonKey()
  final String oldVersion;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final String? failureMessage;
  @override
  @JsonKey()
  final bool isNew;
  @override
  @JsonKey()
  final PublicAppInfo appInfo;

  /// Create a copy of SettingsAboutUsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SettingsAboutUsStateCopyWith<_SettingsAboutUsState> get copyWith =>
      __$SettingsAboutUsStateCopyWithImpl<_SettingsAboutUsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SettingsAboutUsState &&
            (identical(other.oldVersion, oldVersion) ||
                other.oldVersion == oldVersion) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage) &&
            (identical(other.isNew, isNew) || other.isNew == isNew) &&
            (identical(other.appInfo, appInfo) || other.appInfo == appInfo));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, oldVersion, isLoading, failureMessage, isNew, appInfo);

  @override
  String toString() {
    return 'SettingsAboutUsState(oldVersion: $oldVersion, isLoading: $isLoading, failureMessage: $failureMessage, isNew: $isNew, appInfo: $appInfo)';
  }
}

/// @nodoc
abstract mixin class _$SettingsAboutUsStateCopyWith<$Res>
    implements $SettingsAboutUsStateCopyWith<$Res> {
  factory _$SettingsAboutUsStateCopyWith(_SettingsAboutUsState value,
          $Res Function(_SettingsAboutUsState) _then) =
      __$SettingsAboutUsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String oldVersion,
      bool isLoading,
      String? failureMessage,
      bool isNew,
      PublicAppInfo appInfo});

  @override
  $PublicAppInfoCopyWith<$Res> get appInfo;
}

/// @nodoc
class __$SettingsAboutUsStateCopyWithImpl<$Res>
    implements _$SettingsAboutUsStateCopyWith<$Res> {
  __$SettingsAboutUsStateCopyWithImpl(this._self, this._then);

  final _SettingsAboutUsState _self;
  final $Res Function(_SettingsAboutUsState) _then;

  /// Create a copy of SettingsAboutUsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? oldVersion = null,
    Object? isLoading = null,
    Object? failureMessage = freezed,
    Object? isNew = null,
    Object? appInfo = null,
  }) {
    return _then(_SettingsAboutUsState(
      oldVersion: null == oldVersion
          ? _self.oldVersion
          : oldVersion // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      failureMessage: freezed == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      isNew: null == isNew
          ? _self.isNew
          : isNew // ignore: cast_nullable_to_non_nullable
              as bool,
      appInfo: null == appInfo
          ? _self.appInfo
          : appInfo // ignore: cast_nullable_to_non_nullable
              as PublicAppInfo,
    ));
  }

  /// Create a copy of SettingsAboutUsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicAppInfoCopyWith<$Res> get appInfo {
    return $PublicAppInfoCopyWith<$Res>(_self.appInfo, (value) {
      return _then(_self.copyWith(appInfo: value));
    });
  }
}

// dart format on
