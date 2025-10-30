// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SettingsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsEvent()';
  }
}

/// @nodoc
class $SettingsEventCopyWith<$Res> {
  $SettingsEventCopyWith(SettingsEvent _, $Res Function(SettingsEvent) __);
}

/// Adds pattern-matching-related methods to [SettingsEvent].
extension SettingsEventPatterns on SettingsEvent {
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
    TResult Function(GetVersionInfo value)? getVersionInfo,
    TResult Function(InitialUserName value)? initialUserName,
    TResult Function(ValidateUserName value)? validateUserName,
    TResult Function(EditUserName value)? editUserName,
    TResult Function(LogOut value)? logout,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetVersionInfo() when getVersionInfo != null:
        return getVersionInfo(_that);
      case InitialUserName() when initialUserName != null:
        return initialUserName(_that);
      case ValidateUserName() when validateUserName != null:
        return validateUserName(_that);
      case EditUserName() when editUserName != null:
        return editUserName(_that);
      case LogOut() when logout != null:
        return logout(_that);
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
    required TResult Function(GetVersionInfo value) getVersionInfo,
    required TResult Function(InitialUserName value) initialUserName,
    required TResult Function(ValidateUserName value) validateUserName,
    required TResult Function(EditUserName value) editUserName,
    required TResult Function(LogOut value) logout,
  }) {
    final _that = this;
    switch (_that) {
      case GetVersionInfo():
        return getVersionInfo(_that);
      case InitialUserName():
        return initialUserName(_that);
      case ValidateUserName():
        return validateUserName(_that);
      case EditUserName():
        return editUserName(_that);
      case LogOut():
        return logout(_that);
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
    TResult? Function(GetVersionInfo value)? getVersionInfo,
    TResult? Function(InitialUserName value)? initialUserName,
    TResult? Function(ValidateUserName value)? validateUserName,
    TResult? Function(EditUserName value)? editUserName,
    TResult? Function(LogOut value)? logout,
  }) {
    final _that = this;
    switch (_that) {
      case GetVersionInfo() when getVersionInfo != null:
        return getVersionInfo(_that);
      case InitialUserName() when initialUserName != null:
        return initialUserName(_that);
      case ValidateUserName() when validateUserName != null:
        return validateUserName(_that);
      case EditUserName() when editUserName != null:
        return editUserName(_that);
      case LogOut() when logout != null:
        return logout(_that);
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
    TResult Function()? getVersionInfo,
    TResult Function()? initialUserName,
    TResult Function(String userName, String emptyUserNameMessage,
            String invalidUserNameMessage)?
        validateUserName,
    TResult Function(String nickName, BuildContext context, AccountBloc bloc)?
        editUserName,
    TResult Function(AccountBloc bloc)? logout,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetVersionInfo() when getVersionInfo != null:
        return getVersionInfo();
      case InitialUserName() when initialUserName != null:
        return initialUserName();
      case ValidateUserName() when validateUserName != null:
        return validateUserName(_that.userName, _that.emptyUserNameMessage,
            _that.invalidUserNameMessage);
      case EditUserName() when editUserName != null:
        return editUserName(_that.nickName, _that.context, _that.bloc);
      case LogOut() when logout != null:
        return logout(_that.bloc);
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
    required TResult Function() getVersionInfo,
    required TResult Function() initialUserName,
    required TResult Function(String userName, String emptyUserNameMessage,
            String invalidUserNameMessage)
        validateUserName,
    required TResult Function(
            String nickName, BuildContext context, AccountBloc bloc)
        editUserName,
    required TResult Function(AccountBloc bloc) logout,
  }) {
    final _that = this;
    switch (_that) {
      case GetVersionInfo():
        return getVersionInfo();
      case InitialUserName():
        return initialUserName();
      case ValidateUserName():
        return validateUserName(_that.userName, _that.emptyUserNameMessage,
            _that.invalidUserNameMessage);
      case EditUserName():
        return editUserName(_that.nickName, _that.context, _that.bloc);
      case LogOut():
        return logout(_that.bloc);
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
    TResult? Function()? getVersionInfo,
    TResult? Function()? initialUserName,
    TResult? Function(String userName, String emptyUserNameMessage,
            String invalidUserNameMessage)?
        validateUserName,
    TResult? Function(String nickName, BuildContext context, AccountBloc bloc)?
        editUserName,
    TResult? Function(AccountBloc bloc)? logout,
  }) {
    final _that = this;
    switch (_that) {
      case GetVersionInfo() when getVersionInfo != null:
        return getVersionInfo();
      case InitialUserName() when initialUserName != null:
        return initialUserName();
      case ValidateUserName() when validateUserName != null:
        return validateUserName(_that.userName, _that.emptyUserNameMessage,
            _that.invalidUserNameMessage);
      case EditUserName() when editUserName != null:
        return editUserName(_that.nickName, _that.context, _that.bloc);
      case LogOut() when logout != null:
        return logout(_that.bloc);
      case _:
        return null;
    }
  }
}

/// @nodoc

class GetVersionInfo implements SettingsEvent {
  const GetVersionInfo();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetVersionInfo);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsEvent.getVersionInfo()';
  }
}

/// @nodoc

class InitialUserName implements SettingsEvent {
  const InitialUserName();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InitialUserName);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsEvent.initialUserName()';
  }
}

/// @nodoc

class ValidateUserName implements SettingsEvent {
  const ValidateUserName(
      {required this.userName,
      required this.emptyUserNameMessage,
      required this.invalidUserNameMessage});

  final String userName;
  final String emptyUserNameMessage;
  final String invalidUserNameMessage;

  /// Create a copy of SettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateUserNameCopyWith<ValidateUserName> get copyWith =>
      _$ValidateUserNameCopyWithImpl<ValidateUserName>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateUserName &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.emptyUserNameMessage, emptyUserNameMessage) ||
                other.emptyUserNameMessage == emptyUserNameMessage) &&
            (identical(other.invalidUserNameMessage, invalidUserNameMessage) ||
                other.invalidUserNameMessage == invalidUserNameMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, userName, emptyUserNameMessage, invalidUserNameMessage);

  @override
  String toString() {
    return 'SettingsEvent.validateUserName(userName: $userName, emptyUserNameMessage: $emptyUserNameMessage, invalidUserNameMessage: $invalidUserNameMessage)';
  }
}

/// @nodoc
abstract mixin class $ValidateUserNameCopyWith<$Res>
    implements $SettingsEventCopyWith<$Res> {
  factory $ValidateUserNameCopyWith(
          ValidateUserName value, $Res Function(ValidateUserName) _then) =
      _$ValidateUserNameCopyWithImpl;
  @useResult
  $Res call(
      {String userName,
      String emptyUserNameMessage,
      String invalidUserNameMessage});
}

/// @nodoc
class _$ValidateUserNameCopyWithImpl<$Res>
    implements $ValidateUserNameCopyWith<$Res> {
  _$ValidateUserNameCopyWithImpl(this._self, this._then);

  final ValidateUserName _self;
  final $Res Function(ValidateUserName) _then;

  /// Create a copy of SettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userName = null,
    Object? emptyUserNameMessage = null,
    Object? invalidUserNameMessage = null,
  }) {
    return _then(ValidateUserName(
      userName: null == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      emptyUserNameMessage: null == emptyUserNameMessage
          ? _self.emptyUserNameMessage
          : emptyUserNameMessage // ignore: cast_nullable_to_non_nullable
              as String,
      invalidUserNameMessage: null == invalidUserNameMessage
          ? _self.invalidUserNameMessage
          : invalidUserNameMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class EditUserName implements SettingsEvent {
  const EditUserName(this.nickName, this.context, this.bloc);

  final String nickName;
  final BuildContext context;
  final AccountBloc bloc;

  /// Create a copy of SettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditUserNameCopyWith<EditUserName> get copyWith =>
      _$EditUserNameCopyWithImpl<EditUserName>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditUserName &&
            (identical(other.nickName, nickName) ||
                other.nickName == nickName) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.bloc, bloc) || other.bloc == bloc));
  }

  @override
  int get hashCode => Object.hash(runtimeType, nickName, context, bloc);

  @override
  String toString() {
    return 'SettingsEvent.editUserName(nickName: $nickName, context: $context, bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class $EditUserNameCopyWith<$Res>
    implements $SettingsEventCopyWith<$Res> {
  factory $EditUserNameCopyWith(
          EditUserName value, $Res Function(EditUserName) _then) =
      _$EditUserNameCopyWithImpl;
  @useResult
  $Res call({String nickName, BuildContext context, AccountBloc bloc});
}

/// @nodoc
class _$EditUserNameCopyWithImpl<$Res> implements $EditUserNameCopyWith<$Res> {
  _$EditUserNameCopyWithImpl(this._self, this._then);

  final EditUserName _self;
  final $Res Function(EditUserName) _then;

  /// Create a copy of SettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? nickName = null,
    Object? context = null,
    Object? bloc = null,
  }) {
    return _then(EditUserName(
      null == nickName
          ? _self.nickName
          : nickName // ignore: cast_nullable_to_non_nullable
              as String,
      null == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext,
      null == bloc
          ? _self.bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as AccountBloc,
    ));
  }
}

/// @nodoc

class LogOut implements SettingsEvent {
  const LogOut(this.bloc);

  final AccountBloc bloc;

  /// Create a copy of SettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LogOutCopyWith<LogOut> get copyWith =>
      _$LogOutCopyWithImpl<LogOut>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LogOut &&
            (identical(other.bloc, bloc) || other.bloc == bloc));
  }

  @override
  int get hashCode => Object.hash(runtimeType, bloc);

  @override
  String toString() {
    return 'SettingsEvent.logout(bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class $LogOutCopyWith<$Res>
    implements $SettingsEventCopyWith<$Res> {
  factory $LogOutCopyWith(LogOut value, $Res Function(LogOut) _then) =
      _$LogOutCopyWithImpl;
  @useResult
  $Res call({AccountBloc bloc});
}

/// @nodoc
class _$LogOutCopyWithImpl<$Res> implements $LogOutCopyWith<$Res> {
  _$LogOutCopyWithImpl(this._self, this._then);

  final LogOut _self;
  final $Res Function(LogOut) _then;

  /// Create a copy of SettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? bloc = null,
  }) {
    return _then(LogOut(
      null == bloc
          ? _self.bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as AccountBloc,
    ));
  }
}

// dart format on
