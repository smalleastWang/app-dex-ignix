// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CampaignState {
  bool get hasLoading;
  CampaignConf get conf;
  CampaignUser get user;

  /// Create a copy of CampaignState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CampaignStateCopyWith<CampaignState> get copyWith =>
      _$CampaignStateCopyWithImpl<CampaignState>(
          this as CampaignState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CampaignState &&
            (identical(other.hasLoading, hasLoading) ||
                other.hasLoading == hasLoading) &&
            (identical(other.conf, conf) || other.conf == conf) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, hasLoading, conf, user);

  @override
  String toString() {
    return 'CampaignState(hasLoading: $hasLoading, conf: $conf, user: $user)';
  }
}

/// @nodoc
abstract mixin class $CampaignStateCopyWith<$Res> {
  factory $CampaignStateCopyWith(
          CampaignState value, $Res Function(CampaignState) _then) =
      _$CampaignStateCopyWithImpl;
  @useResult
  $Res call({bool hasLoading, CampaignConf conf, CampaignUser user});

  $CampaignConfCopyWith<$Res> get conf;
  $CampaignUserCopyWith<$Res> get user;
}

/// @nodoc
class _$CampaignStateCopyWithImpl<$Res>
    implements $CampaignStateCopyWith<$Res> {
  _$CampaignStateCopyWithImpl(this._self, this._then);

  final CampaignState _self;
  final $Res Function(CampaignState) _then;

  /// Create a copy of CampaignState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasLoading = null,
    Object? conf = null,
    Object? user = null,
  }) {
    return _then(_self.copyWith(
      hasLoading: null == hasLoading
          ? _self.hasLoading
          : hasLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      conf: null == conf
          ? _self.conf
          : conf // ignore: cast_nullable_to_non_nullable
              as CampaignConf,
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as CampaignUser,
    ));
  }

  /// Create a copy of CampaignState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CampaignConfCopyWith<$Res> get conf {
    return $CampaignConfCopyWith<$Res>(_self.conf, (value) {
      return _then(_self.copyWith(conf: value));
    });
  }

  /// Create a copy of CampaignState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CampaignUserCopyWith<$Res> get user {
    return $CampaignUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc

class _CampaignState implements CampaignState {
  const _CampaignState(
      {this.hasLoading = true,
      this.conf = const CampaignConf(),
      this.user = const CampaignUser()});

  @override
  @JsonKey()
  final bool hasLoading;
  @override
  @JsonKey()
  final CampaignConf conf;
  @override
  @JsonKey()
  final CampaignUser user;

  /// Create a copy of CampaignState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CampaignStateCopyWith<_CampaignState> get copyWith =>
      __$CampaignStateCopyWithImpl<_CampaignState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CampaignState &&
            (identical(other.hasLoading, hasLoading) ||
                other.hasLoading == hasLoading) &&
            (identical(other.conf, conf) || other.conf == conf) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, hasLoading, conf, user);

  @override
  String toString() {
    return 'CampaignState(hasLoading: $hasLoading, conf: $conf, user: $user)';
  }
}

/// @nodoc
abstract mixin class _$CampaignStateCopyWith<$Res>
    implements $CampaignStateCopyWith<$Res> {
  factory _$CampaignStateCopyWith(
          _CampaignState value, $Res Function(_CampaignState) _then) =
      __$CampaignStateCopyWithImpl;
  @override
  @useResult
  $Res call({bool hasLoading, CampaignConf conf, CampaignUser user});

  @override
  $CampaignConfCopyWith<$Res> get conf;
  @override
  $CampaignUserCopyWith<$Res> get user;
}

/// @nodoc
class __$CampaignStateCopyWithImpl<$Res>
    implements _$CampaignStateCopyWith<$Res> {
  __$CampaignStateCopyWithImpl(this._self, this._then);

  final _CampaignState _self;
  final $Res Function(_CampaignState) _then;

  /// Create a copy of CampaignState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? hasLoading = null,
    Object? conf = null,
    Object? user = null,
  }) {
    return _then(_CampaignState(
      hasLoading: null == hasLoading
          ? _self.hasLoading
          : hasLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      conf: null == conf
          ? _self.conf
          : conf // ignore: cast_nullable_to_non_nullable
              as CampaignConf,
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as CampaignUser,
    ));
  }

  /// Create a copy of CampaignState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CampaignConfCopyWith<$Res> get conf {
    return $CampaignConfCopyWith<$Res>(_self.conf, (value) {
      return _then(_self.copyWith(conf: value));
    });
  }

  /// Create a copy of CampaignState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CampaignUserCopyWith<$Res> get user {
    return $CampaignUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

// dart format on
