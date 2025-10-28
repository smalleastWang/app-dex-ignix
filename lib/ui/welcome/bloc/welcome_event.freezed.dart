// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'welcome_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WelcomeEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WelcomeEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WelcomeEvent()';
  }
}

/// @nodoc
class $WelcomeEventCopyWith<$Res> {
  $WelcomeEventCopyWith(WelcomeEvent _, $Res Function(WelcomeEvent) __);
}

/// @nodoc

class Initialize implements WelcomeEvent {
  const Initialize({required this.uri});

  final Uri uri;

  /// Create a copy of WelcomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InitializeCopyWith<Initialize> get copyWith =>
      _$InitializeCopyWithImpl<Initialize>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Initialize &&
            (identical(other.uri, uri) || other.uri == uri));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uri);

  @override
  String toString() {
    return 'WelcomeEvent.initialize(uri: $uri)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $WelcomeEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({Uri uri});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of WelcomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? uri = null,
  }) {
    return _then(Initialize(
      uri: null == uri
          ? _self.uri
          : uri // ignore: cast_nullable_to_non_nullable
              as Uri,
    ));
  }
}

/// @nodoc

class Nonce implements WelcomeEvent {
  const Nonce({required this.address});

  final String address;

  /// Create a copy of WelcomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NonceCopyWith<Nonce> get copyWith =>
      _$NonceCopyWithImpl<Nonce>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Nonce &&
            (identical(other.address, address) || other.address == address));
  }

  @override
  int get hashCode => Object.hash(runtimeType, address);

  @override
  String toString() {
    return 'WelcomeEvent.nonce(address: $address)';
  }
}

/// @nodoc
abstract mixin class $NonceCopyWith<$Res>
    implements $WelcomeEventCopyWith<$Res> {
  factory $NonceCopyWith(Nonce value, $Res Function(Nonce) _then) =
      _$NonceCopyWithImpl;
  @useResult
  $Res call({String address});
}

/// @nodoc
class _$NonceCopyWithImpl<$Res> implements $NonceCopyWith<$Res> {
  _$NonceCopyWithImpl(this._self, this._then);

  final Nonce _self;
  final $Res Function(Nonce) _then;

  /// Create a copy of WelcomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? address = null,
  }) {
    return _then(Nonce(
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Login implements WelcomeEvent {
  const Login({required this.address, required this.signature});

  final String address;
  final String signature;

  /// Create a copy of WelcomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginCopyWith<Login> get copyWith =>
      _$LoginCopyWithImpl<Login>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Login &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.signature, signature) ||
                other.signature == signature));
  }

  @override
  int get hashCode => Object.hash(runtimeType, address, signature);

  @override
  String toString() {
    return 'WelcomeEvent.login(address: $address, signature: $signature)';
  }
}

/// @nodoc
abstract mixin class $LoginCopyWith<$Res>
    implements $WelcomeEventCopyWith<$Res> {
  factory $LoginCopyWith(Login value, $Res Function(Login) _then) =
      _$LoginCopyWithImpl;
  @useResult
  $Res call({String address, String signature});
}

/// @nodoc
class _$LoginCopyWithImpl<$Res> implements $LoginCopyWith<$Res> {
  _$LoginCopyWithImpl(this._self, this._then);

  final Login _self;
  final $Res Function(Login) _then;

  /// Create a copy of WelcomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? address = null,
    Object? signature = null,
  }) {
    return _then(Login(
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      signature: null == signature
          ? _self.signature
          : signature // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoginSuccess implements WelcomeEvent {
  const LoginSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoginSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WelcomeEvent.loginSuccess()';
  }
}

/// @nodoc

class FailureMessage implements WelcomeEvent {
  const FailureMessage({required this.failureMessage});

  final String failureMessage;

  /// Create a copy of WelcomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FailureMessageCopyWith<FailureMessage> get copyWith =>
      _$FailureMessageCopyWithImpl<FailureMessage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FailureMessage &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failureMessage);

  @override
  String toString() {
    return 'WelcomeEvent.failureMessage(failureMessage: $failureMessage)';
  }
}

/// @nodoc
abstract mixin class $FailureMessageCopyWith<$Res>
    implements $WelcomeEventCopyWith<$Res> {
  factory $FailureMessageCopyWith(
          FailureMessage value, $Res Function(FailureMessage) _then) =
      _$FailureMessageCopyWithImpl;
  @useResult
  $Res call({String failureMessage});
}

/// @nodoc
class _$FailureMessageCopyWithImpl<$Res>
    implements $FailureMessageCopyWith<$Res> {
  _$FailureMessageCopyWithImpl(this._self, this._then);

  final FailureMessage _self;
  final $Res Function(FailureMessage) _then;

  /// Create a copy of WelcomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failureMessage = null,
  }) {
    return _then(FailureMessage(
      failureMessage: null == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
